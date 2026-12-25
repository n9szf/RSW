// =====================================================================
//  MILWAUKEE ROAD - MISSOULA, MONT. PASSENGER DEPOT (1910; J. A. Lindstrand, architect)
//  Rib Side Works, 24 Dec 2026.  First model.  Drawn from the company drawings.
//  EVIDENCE: C.M.&P.S. Ry Bridge and Building Dept drawings B-653 and on, May 1910, ICC no. 16-602, sheets 1-3 and 8-11 (floor plans, all
//   elevations, baggage room plan, sections and elevations) at the Milwaukee Public Library, digital items 7627-7647; colour photographs.
//  WRITTEN ON THE DRAWINGS: 94 x 44 ft, both towers 16 ft square, the place and width of every opening, storey heights (15 ft 0 1/4, 12 ft 3 1/2),
//   tower heights (37 ft 6, 11 ft 8, 9 ft 7, 5 ft 0); baggage and express building 76 x 28 ft.  SCALED from the elevations: roofs, parapets, canopies.
//  ESTIMATE: the gap between the two buildings (GAP) and how they line up; furniture; colours, by eye from photographs.
//  Sheets are in copyright: used to model from, not copied into RSW.
//  Data in feet: x along the track, low x = right-hand end seen from the track (west), y = 0 town side, track side y = 44.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
COL_BRICK = "#BC7B50"; COL_STONE = "#D2C6AE"; COL_FOUND = "#BFB6A4"; COL_ROOF = "#8E4B38"; COL_TRIM = "#4F3A2E"; COL_SASH = "#4F3A2E"; COL_DOOR = "#5C3B28"; COL_STUC = "#D9CDB4";
GAP = 36;                 // ESTIMATE, ft between the depot and the baggage building
BAGGAGE = true;           // false = the depot alone
FLOOR = 2.6; F2 = 18.6;   // floors above the platform, ft
A = [0, 94, 0, 44];       // main building
Q = [-GAP - 76, 76, 15, 28];  // baggage and express building
// openings: [centre, side (0 town, 1 track, 2 low-x end, 3 high-x end), width, bottom, top, kind]
//  kind 0 sash, 1 transom of upright lights, 2 sash with round head (top = where the arch starts), 3 entrance doors with transom, 4 baggage doors, 5 single door
O = [[88.156, 1, 2.917, 5, 11.9, 0], [88.156, 1, 2.917, 12.55, 15.02, 1], [83.844, 1, 2.917, 5, 11.9, 0], [83.844, 1, 2.917, 12.55, 15.02, 1],
     [73.958, 1, 3.917, 5, 11.9, 0], [73.958, 1, 3.917, 12.55, 15.02, 1], [67.958, 1, 3.917, 5, 11.9, 0], [67.958, 1, 3.917, 12.55, 15.02, 1],
     [61.958, 1, 3.917, 5, 11.9, 0], [61.958, 1, 3.917, 12.55, 15.02, 1], [55.958, 1, 3.917, 5, 11.9, 0], [55.958, 1, 3.917, 12.55, 15.02, 1],
     [46.958, 1, 6.917, 2.6, 11.6, 3], [37.958, 1, 3.917, 5, 11.9, 0], [37.958, 1, 3.917, 12.55, 15.02, 1], [31.958, 1, 3.917, 5, 11.9, 0],
     [31.958, 1, 3.917, 12.55, 15.02, 1], [25.958, 1, 3.917, 5, 11.9, 0], [25.958, 1, 3.917, 12.55, 15.02, 1], [19.958, 1, 3.917, 5, 11.9, 0],
     [19.958, 1, 3.917, 12.55, 15.02, 1], [7.958, 1, 6.917, 2.6, 11.6, 3], [88.167, 0, 3.917, 5, 11.9, 0], [88.167, 0, 3.917, 12.55, 15.02, 1],
     [82.5, 0, 3.917, 5, 11.9, 0], [82.5, 0, 3.917, 12.55, 15.02, 1], [74, 0, 3.917, 5, 11.9, 0], [74, 0, 3.917, 12.55, 15.02, 1],
     [68, 0, 3.917, 5, 11.9, 0], [68, 0, 3.917, 12.55, 15.02, 1], [62, 0, 3.917, 5, 11.9, 0], [62, 0, 3.917, 12.55, 15.02, 1],
     [56, 0, 3.917, 5, 11.9, 0], [56, 0, 3.917, 12.55, 15.02, 1], [47, 0, 6.917, 2.6, 11.6, 3], [38, 0, 3.917, 5, 11.9, 0],
     [38, 0, 3.917, 12.55, 15.02, 1], [32, 0, 3.917, 5, 11.9, 0], [32, 0, 3.917, 12.55, 15.02, 1], [26, 0, 3.917, 5, 11.9, 0],
     [26, 0, 3.917, 12.55, 15.02, 1], [20, 0, 3.917, 5, 11.9, 0], [20, 0, 3.917, 12.55, 15.02, 1], [11.5, 0, 3.917, 5, 11.9, 0],
     [11.5, 0, 3.917, 12.55, 15.02, 1], [5.833, 0, 3.917, 5, 11.9, 0], [5.833, 0, 3.917, 12.55, 15.02, 1], [7.271, 3, 3.917, 5, 11.9, 0],
     [7.271, 3, 3.917, 12.55, 15.02, 1], [12.938, 3, 3.917, 5, 11.9, 0], [12.938, 3, 3.917, 12.55, 15.02, 1], [18.604, 3, 3.917, 5, 11.9, 0],
     [18.604, 3, 3.917, 12.55, 15.02, 1], [24.271, 3, 3.917, 5, 11.9, 0], [24.271, 3, 3.917, 12.55, 15.02, 1], [36, 3, 6.917, 2.6, 11.6, 3],
     [5.833, 2, 3.917, 5, 11.9, 0], [5.833, 2, 3.917, 12.55, 15.02, 1], [11.5, 2, 3.917, 5, 11.9, 0], [11.5, 2, 3.917, 12.55, 15.02, 1],
     [17.167, 2, 3.917, 5, 11.9, 0], [17.167, 2, 3.917, 12.55, 15.02, 1], [33.844, 2, 2.917, 5, 11.9, 0], [33.844, 2, 2.917, 12.55, 15.02, 1],
     [38.156, 2, 2.917, 5, 11.9, 0], [38.156, 2, 2.917, 12.55, 15.02, 1], [88.156, 1, 2.917, 20.5, 27.3, 0], [83.844, 1, 2.917, 20.5, 27.3, 0],
     [74.002, 1, 3.917, 20.5, 25.35, 2], [68.002, 1, 3.917, 20.5, 25.35, 2], [62.002, 1, 3.917, 20.5, 25.35, 2], [56.002, 1, 3.917, 20.5, 25.35, 2],
     [50.002, 1, 3.917, 20.5, 25.35, 2], [44.002, 1, 3.917, 20.5, 25.35, 2], [38.002, 1, 3.917, 20.5, 25.35, 2], [32.002, 1, 3.917, 20.5, 25.35, 2],
     [26.002, 1, 3.917, 20.5, 25.35, 2], [20.002, 1, 3.917, 20.5, 25.35, 2], [10.16, 1, 2.917, 20.5, 27.3, 0], [5.847, 1, 2.917, 20.5, 27.3, 0],
     [88.167, 0, 3.917, 20.5, 25.35, 2], [82.5, 0, 3.917, 20.5, 25.35, 2], [74.002, 0, 3.917, 20.5, 25.35, 2], [68.002, 0, 3.917, 20.5, 25.35, 2],
     [62.002, 0, 3.917, 20.5, 25.35, 2], [56.002, 0, 3.917, 20.5, 25.35, 2], [50.002, 0, 3.917, 20.5, 25.35, 2], [44.002, 0, 3.917, 20.5, 25.35, 2],
     [38.002, 0, 3.917, 20.5, 25.35, 2], [32.002, 0, 3.917, 20.5, 25.35, 2], [26.002, 0, 3.917, 20.5, 25.35, 2], [20.002, 0, 3.917, 20.5, 25.35, 2],
     [11.5, 0, 3.917, 20.5, 25.35, 2], [5.833, 0, 3.917, 20.5, 25.35, 2], [7.271, 3, 3.917, 20.5, 25.35, 2], [12.938, 3, 3.917, 20.5, 25.35, 2],
     [18.604, 3, 3.917, 20.5, 25.35, 2], [24.271, 3, 3.917, 20.5, 25.35, 2], [33.833, 3, 2.917, 20.5, 27.3, 0], [38.146, 3, 2.917, 20.5, 27.3, 0],
     [5.833, 2, 3.917, 20.5, 25.35, 2], [11.5, 2, 3.917, 20.5, 25.35, 2], [17.167, 2, 3.917, 20.5, 25.35, 2], [33.844, 2, 2.917, 20.5, 27.3, 0],
     [38.156, 2, 2.917, 20.5, 27.3, 0], [25.5, 2, 2.917, 20.5, 25.85, 2], [25.5, 2, 2.917, 13.4, 18.2, 0]];
BO = [for (o = [[-4.917, 1, 3.5, 9.2, 11.9, 0], [-4.917, 1, 3.5, 12.55, 15.02, 1], [-11.792, 1, 3.5, 9.2, 11.9, 0], [-11.792, 1, 3.5, 12.55, 15.02, 1],
     [-22.875, 1, 7, 0.6, 9.6, 4], [-22.875, 1, 7, 10.1, 15.02, 1], [-37.208, 1, 3.5, 9.2, 11.9, 0], [-37.208, 1, 3.5, 12.55, 15.02, 1],
     [-51.542, 1, 7, 0.6, 9.6, 4], [-51.542, 1, 7, 10.1, 15.02, 1], [-64.208, 1, 3.5, 5, 11.9, 0], [-64.208, 1, 3.5, 12.55, 15.02, 1],
     [-71.083, 1, 3.5, 5, 11.9, 0], [-71.083, 1, 3.5, 12.55, 15.02, 1], [-6.75, 0, 3.2, 0.6, 9.6, 5], [-6.75, 0, 3.2, 10.1, 15.02, 1],
     [-13.25, 0, 3.2, 0.6, 9.6, 5], [-13.25, 0, 3.2, 10.1, 15.02, 1], [-22.875, 0, 7, 0.6, 9.6, 4], [-22.875, 0, 7, 10.1, 15.02, 1],
     [-37.208, 0, 3.5, 9.2, 11.9, 0], [-37.208, 0, 3.5, 12.55, 15.02, 1], [-51.542, 0, 7, 0.6, 9.6, 4], [-51.542, 0, 7, 10.1, 15.02, 1],
     [-64.208, 0, 3.5, 5, 11.9, 0], [-64.208, 0, 3.5, 12.55, 15.02, 1], [-71.083, 0, 3.5, 5, 11.9, 0], [-71.083, 0, 3.5, 12.55, 15.02, 1],
     [6.25, 2, 3.4, 5, 11.9, 0], [6.25, 2, 3.4, 12.55, 15.02, 1], [14, 2, 3.4, 0.6, 9.6, 5], [14, 2, 3.4, 10.1, 15.02, 1],
     [21.75, 2, 3.4, 5, 11.9, 0], [21.75, 2, 3.4, 12.55, 15.02, 1], [7.4, 3, 3.5, 5, 11.9, 0], [7.4, 3, 3.5, 12.55, 15.02, 1],
     [20.6, 3, 3.5, 9.2, 11.9, 0], [20.6, 3, 3.5, 12.55, 15.02, 1]]) [o[0] - (o[1] < 2 ? GAP : -15), o[1], o[2], o[3], o[4], o[5]]];

module cut(B, o) on_face(B, o[0], o[1]) { translate([-ft(o[2] / 2), ft(o[3]), -ft(1.6)]) cube([ft(o[2]), ft(o[4] - o[3]), ft(2)]);
    if (o[5] == 2) translate([0, ft(o[4]), -ft(1.6)]) cylinder(r = ft(o[2] / 2), h = ft(2), $fn = 36); }
module bar(x, y, w, h, d = 0.12) translate([ft(x), ft(y), -ft(0.45)]) cube([ft(w), ft(h), ft(d + 0.2)]);
module fill(o) { w = o[2]; z = o[3]; h = o[4] - z; k = o[5]; t = 0.22;
    if (k < 3) { paint("glass") translate([-ft(w / 2), ft(z), -ft(0.4)]) { cube([ft(w), ft(h), ft(0.08)]); if (k == 2) translate([ft(w / 2), ft(h), 0]) cylinder(r = ft(w / 2), h = ft(0.08), $fn = 36); }
        paint("sash") { for (x = [-w / 2, w / 2 - t]) bar(x, z, t, h); bar(-w / 2, z, w, t); if (k < 2) bar(-w / 2, z + h - t, w, t); if (k != 1) bar(-w / 2, z + h * (k == 2 ? 0.62 : 0.5), w, 0.2);
            if (k == 1) for (i = [-1, 0, 1]) bar(i * w / 4 - 0.05, z, 0.1, h);
            if (k == 2) { for (i = [-1, 1]) bar(i * w / 6 - 0.05, z, 0.1, h); translate([0, ft(z + h), -ft(0.45)]) intersection() { translate([-ft(w), 0, 0]) cube([ft(2 * w), ft(w), ft(1)]);
                union() { difference() { cylinder(r = ft(w / 2 + 0.02), h = ft(0.32), $fn = 36); translate([0, 0, -1]) cylinder(r = ft(w / 2 - t), h = ft(1), $fn = 36); } difference() { cylinder(r = ft(w / 5 + 0.05), h = ft(0.3), $fn = 24); translate([0, 0, -1]) cylinder(r = ft(w / 5 - 0.06), h = ft(1), $fn = 24); }
                    for (a = [45, 90, 135]) rotate(a) translate([ft(w / 5), -ft(0.05), 0]) cube([ft(w * 0.29), ft(0.1), ft(0.3)]); } } } } }
    else { dh = k == 3 ? 7.0 : h; paint("doors") bar(-w / 2, z, w, dh, 0.05); paint("trim") { for (x = [-w / 2, w / 2 - t]) bar(x, z, t, h, 0.2); bar(-w / 2, z + dh - 0.1, w, 0.35, 0.2); if (k != 5) bar(-0.08, z, 0.16, dh, 0.15);
            if (k != 3) for (i = [0.28, 0.6]) bar(-w / 2, z + dh * i, w, 0.25, 0.12); }
        if (k == 3) paint("glass") { for (i = [-1, 1]) bar(i * w / 4 - 0.85, z + 2.6, 1.7, 3.6, 0.12); translate([-ft(w / 2), ft(z + dh + 0.2), -ft(0.4)]) cube([ft(w), ft(h - dh - 0.2), ft(0.08)]); } } }
module shell(B, z1, L, fl) { paint("brick") difference() { fbox(B[0], B[2], 0.4, B[1], B[3], z1 - 0.4); fbox(B[0] + 1.2, B[2] + 1.2, fl, B[1] - 2.4, B[3] - 2.4, 99); for (o = L) cut(B, o); }
    paint("doors") fbox(B[0] + 1.15, B[2] + 1.15, fl - 0.05, B[1] - 2.3, B[3] - 2.3, 0.06);
    paint("foundation") { fbox(B[0], B[2], 0, B[1], B[3], 0.4); for (r = [[0.4, 4.6, 0.3], [0.4, 1.3, 0.55]]) difference() { fbox(B[0] - r[2], B[2] - r[2], 0, B[1] + 2 * r[2], B[3] + 2 * r[2], r[1] + 0.4); fbox(B[0] + 0.1, B[2] + 0.1, -1, B[1] - 0.2, B[3] - 0.2, 9);
        for (o = L) if (o[3] < 5) on_face(B, o[0], o[1]) translate([-ft(o[2] / 2), ft(o[3] - 0.01), -ft(1)]) cube([ft(o[2]), ft(9), ft(2)]); } }
    for (o = L) on_face(B, o[0], o[1]) fill(o); }
module sill(B, L, z, h, d, grow, kinds, zt) paint("stone") for (o = L) if (len(search(o[5], kinds)) > 0 && abs(o[3] - zt) < 0.2) on_face(B, o[0], o[1]) translate([-ft(o[2] / 2 + grow), ft(z), -ft(0.1)]) cube([ft(o[2] + 2 * grow), ft(h), ft(d + 0.1)]);
shell(A, 29.6, O, FLOOR);
sill(A, O, 19.3, 1.2, 0.35, 1.1, [0, 2], 20.5);  sill(A, O, 11.93, 0.62, 0.3, 1.1, [1], 12.55);
// round heads: brick hoods and cement blocks where the arches spring
module hood(w, z) { paint("brick") translate([0, ft(z), 0]) intersection() { translate([-ft(w), 0, -1]) cube([ft(2 * w), ft(w), ft(9)]); difference() { cylinder(r = ft(w / 2 + 1.05), h = ft(0.22), $fn = 40); translate([0, 0, -2]) cylinder(r = ft(w / 2), h = ft(9), $fn = 40); } }
    paint("stone") for (k = [-1, 1]) translate([ft(k * (w / 2 + 0.55)) - ft(0.45), ft(z - 0.75), 0]) cube([ft(0.9), ft(0.75), ft(0.3)]); }
for (o = O) if (o[5] == 2) on_face(A, o[0], o[1]) hood(o[2], o[4]);
// towers: a = low-x edge, sp = where the round window heads start, cap = top of the corner piers, bot = their foot, hi = the tall one
module tower(a, sp, cap, bot, hi) if (DEPOT_ROOF) { T = [a, 16, 28, 16]; rg = cap + 5; C = [5.844, 10.156]; r = 1.458;
    paint("brick") difference() { fbox(a, 28, 29, 16, 16, cap - 29); fbox(a + 1.3, 29.3, 30, 13.4, 13.4, cap - 31);
        for (s = [0 : 3], c = C) on_face(T, (s < 2 ? a : 28) + c, s) { translate([-ft(r), ft(29.5), -ft(0.4)]) cube([ft(2 * r), ft(sp - 29.5), ft(1)]); translate([0, ft(sp), -ft(0.4)]) cylinder(r = ft(r), h = ft(1), $fn = 36);
            translate([-ft(r), ft(sp - 3.6), -ft(2)]) cube([ft(2 * r), ft(3.6), ft(3)]); translate([0, ft(sp), -ft(2)]) cylinder(r = ft(r), h = ft(3), $fn = 36); }
        if (hi) for (s = [0 : 3], k = [-1, 1]) on_face(T, (s < 2 ? a : 28) + 8 + k * 4.7, s) { translate([-ft(0.7), ft(cap - 6), -ft(2)]) cube([ft(1.4), ft(2.9), ft(3)]); translate([0, ft(cap - 3.1), -ft(2)]) cylinder(r = ft(0.7), h = ft(3), $fn = 24); } }
    for (s = [0 : 3]) { m = (s < 2 ? a : 28);
        for (c = C) on_face(T, m + c, s) { fill([0, s, 2 * r, sp - 3.6, sp, 2]); hood(2 * r, sp); paint("stone") translate([-ft(r), ft(sp - 4.4), -ft(0.38)]) cube([ft(2 * r), ft(0.75), ft(0.5)]); }
        if (hi) for (k = [-1, 1]) on_face(T, m + 8 + k * 4.7, s) { fill([0, s, 1.4, cap - 6, cap - 3.1, 2]); hood(1.4, cap - 3.1); paint("stone") translate([-ft(1.1), ft(cap - 7.6), 0]) cube([ft(2.2), ft(0.75), ft(0.3)]); }
        on_face(T, m + 8, s) { H = [[1.7, rg - 0.4], [2.6, rg - 0.5], [3.45, rg - 1.7], [4.4, rg - 2.2], [5.3, rg - 3.6], [6.2, rg - 4.6], [7.4, rg - 5]];     // the curved parapet
            Z = concat([for (i = [6 : -1 : 0]) H[i]], [for (q = H) [-q[0], q[1]]]);
            paint("brick") translate([0, 0, -ft(1)]) linear_extrude(ft(1)) polygon(concat([[ft(-7.4), ft(cap - 0.5)], [ft(7.4), ft(cap - 0.5)]], [for (p = Z) [ft(p[0]), ft(p[1])]]));
            paint("stone") for (k = [0, 1], i = [0 : 5]) mirror([k, 0, 0]) hull() for (p = [H[i], H[i + 1]]) translate([ft(p[0]), ft(p[1]) - ft(0.35), -ft(1.1)]) cylinder(r = ft(0.35), h = ft(1.4), $fn = 10);
            paint("brick") translate([-ft(1.75), ft(cap + (hi ? -3.2 : 0.3)), -ft(1)]) cube([ft(3.5), ft(rg - cap + 1 + (hi ? 3.2 : -0.3)), ft(1.4)]);
            paint("stone") { translate([0, 0, -ft(1.2)]) linear_extrude(ft(1.9)) polygon([for (p = [[-2.1, rg + 1], [2.1, rg + 1], [2.1, rg + 1.9], [0, rg + 2.6], [-2.1, rg + 1.9]]) [ft(p[0]), ft(p[1])]]);
                difference() { translate([-ft(1), ft(rg - 5.3), 0]) cube([ft(2), ft(5.6), ft(0.55)]); translate([-ft(0.4), ft(rg - 4.7), ft(0.2)]) cube([ft(0.8), ft(4.4), ft(1)]); }
                if (hi) { translate([-ft(2.2), ft(cap - 3.2), 0]) cube([ft(4.4), ft(0.7), ft(0.75)]); for (x = [-1.8, -0.4, 1]) translate([ft(x), ft(cap - 9.6), 0]) cube([ft(0.8), ft(0.9), ft(0.5)]); }
                else for (x = [-1.4, -0.3, 0.8]) translate([ft(x), ft(cap - 0.4), 0]) cube([ft(0.6), ft(0.7), ft(0.4)]); }
            if (hi) paint("brick") translate([-ft(2.05), ft(cap - 8.8), 0]) cube([ft(4.1), ft(5.7), ft(0.6)]); } }
    for (x = [a - 0.5, a + 15], y = [27.5, 43]) {       // corner piers
        paint("brick") { fbox(x, y, bot, 1.5, 1.5, cap - bot); fbox(x + 0.05, y + 0.05, cap, 1.4, 1.4, rg - cap + 1.8); }
        paint("stone") { hull() { fbox(x - 0.25, y - 0.25, bot, 2, 2, 0.6); fbox(x + 0.5, y + 0.5, bot - 1.3, 0.5, 0.5, 0.1); } fbox(x - 0.3, y - 0.3, cap - 0.7, 2.1, 2.1, 0.8); fbox(x - 0.2, y - 0.2, rg + 1.4, 1.9, 1.9, 0.4); fbox(x - 0.4, y - 0.4, rg + 1.8, 2.3, 2.3, 1.2); } }
    paint("roof") { roof_solid(a + 0.8, 14.4, 28.8, 14.4, cap - 0.2, 0.68, 1); roof_solid(a + 0.8, 14.4, 28.8, 14.4, cap - 0.2, 0.68, 2); } }
tower(78, 64.8, 79.4, 69.8, true);
tower(0, 43.3, 47.9, 41.9, false);
// tile roof with deep eaves, cut round the towers
module towers_out() for (a = [-9, 78]) fbox(a, 28, 20, 25, 25, 99);
if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(-3, 100, -3, 50, 29.6, 0.49, 0); towers_out(); }
    paint("trim") difference() { union() { fbox(-3, -3, 29, 100, 50, 0.6); fbox(-3.3, -3.3, 29.4, 100.6, 50.6, 0.7);
            for (x = [2 : 4 : 92]) { fbox(x, -2.4, 28.5, 0.7, 2.4, 0.6); fbox(x, 44, 28.5, 0.7, 2.4, 0.6); } for (y = [2 : 4 : 42]) { fbox(-2.4, y, 28.5, 2.4, 0.7, 0.6); fbox(94, y, 28.5, 2.4, 0.7, 0.6); } }
        fbox(1, 1, 0, 92, 42, 99); towers_out(); } }
// entrances: cement steps, iron canopies
E = [for (o = O) if (o[5] == 3) o];
for (o = E) on_face(A, o[0], o[1]) paint("foundation") for (i = [0 : 3]) translate([-ft(o[2] / 2 + 0.8 + i), 0, 0]) cube([ft(o[2] + 1.6 + 2 * i), ft(2.6 - i * 0.65), ft(1.5 + i)]);
if (DEPOT_ROOF) for (o = E) if (!(o[1] == 1 && o[0] < 20)) on_face(A, o[0], o[1]) { w = 10.8;
    paint("trim") { translate([-ft(w / 2), ft(12.2), 0]) difference() { cube([ft(w), ft(1.2), ft(5.6)]); translate([ft(0.3), -1, -1]) cube([ft(w - 0.6), ft(3), ft(5.3)]); } for (x = [-w / 2, -1.9, 1.7, w / 2 - 0.2]) hull() { translate([ft(x), ft(15.8), 0]) cube(ft(0.2)); translate([ft(x), ft(13.3), ft(5.3)]) cube(ft(0.2)); }
        for (k = [-1, 1]) hull() { translate([ft(k * (w / 2 - 0.3)), ft(18.6), 0]) sphere(ft(0.1), $fn = 6); translate([ft(k * (w / 2 - 0.3)), ft(13.5), ft(5.3)]) sphere(ft(0.1), $fn = 6); } }
    paint("glass") hull() { translate([-ft(w / 2), ft(15.7), 0]) cube([ft(w), ft(0.1), ft(0.1)]); translate([-ft(w / 2), ft(13.3), ft(5.4)]) cube([ft(w), ft(0.1), ft(0.1)]); } }
// rooms of the plan: [x0, y0, length, width]; benches from the plan
module wall_x(x, y0, y1, z, h, dr = -1) paint("stucco") difference() { fbox(x - 0.25, y0, z, 0.5, y1 - y0, h); if (dr > 0) fbox(x - 1, dr - 2, z - 1, 2, 4, 8.5); }
module wall_y(y, x0, x1, z, h, dr = -1) paint("stucco") difference() { fbox(x0, y - 0.25, z, x1 - x0, 0.5, h); if (dr > 0) fbox(dr - 2, y - 1, z - 1, 4, 2, 8.5); }
if (DEPOT_INTERIOR) { h = 15.4; wall_x(77.7, 1.2, 42.8, FLOOR, h, 10); wall_y(29.2, 77.7, 92.8, FLOOR, h);                    // women's rest room, vestibule
    wall_x(34.7, 1.2, 42.8, FLOOR, h, 19); wall_y(23.5, 1.2, 34.7, FLOOR, h, 28); for (x = [22.7, 14.6]) wall_x(x, 23.5, 42.8, FLOOR, h, x < 20 ? 38 : -1);     // smoking room, ticket office, toilets, stair hall
    paint("doors") { for (x = [67.7, 59.2, 50.7, 38.3], y = [6, 23.6]) if (!(x < 40 && y > 10)) { fbox(x, y, FLOOR, 4.3, 11.8, 1.5); fbox(x + 2, y, FLOOR, 0.3, 11.8, 3.2); }
        for (x = [26, 16.4, 6.8]) { fbox(x, 6, FLOOR, 4.3, 11.8, 1.5); fbox(x + 2, 6, FLOOR, 0.3, 11.8, 3.2); } fbox(33.2, 28, FLOOR, 1.2, 13, 3.6); fbox(24, 39, FLOOR, 8, 3, 2.6); }
    for (i = [0 : 13]) paint("doors") fbox(1.4, 26 + i * 0.95, FLOOR + i * 1.1, 4.4, 0.95, 1.1);
    if (DEPOT_ROOF) { paint("doors") difference() { fbox(1.1, 1.1, F2 - 0.6, 91.8, 41.8, 0.6); fbox(1.3, 26, F2 - 1, 4.6, 13.6, 2); } wall_y(19, 16, 78, F2, 10, 60); wall_y(24.5, 16, 78, F2, 10, 50); for (x = [78, 28.5]) wall_x(x, 1.2, 19, F2, 10, 10); for (x = [78, 64.5, 28.5]) wall_x(x, 24.5, 42.8, F2, 10, 33); } }
// baggage and express building
if (BAGGAGE) { shell(Q, 17.6, BO, 0.6); sill(Q, BO, 11.93, 0.62, 0.3, 0.7, [1], 12.55); sill(Q, BO, 8.5, 0.7, 0.35, 0.7, [0], 9.2);
    if (DEPOT_ROOF) { paint("roof") roof_solid(Q[0] - 3, 82, Q[2] - 3, 34, 17.4, 0.47, 0); paint("trim") difference() { fbox(Q[0] - 3, Q[2] - 3, 16.8, 82, 34, 0.7); fbox(Q[0] + 1, Q[2] + 1, 0, 74, 26, 99); }
        paint("brick") fbox(Q[0] + 71.6, Q[2] + 0.4, 17, 2.9, 2.9, 11); paint("stone") { fbox(Q[0] + 71.3, Q[2] + 0.1, 26.6, 3.5, 3.5, 0.5); fbox(Q[0] + 71.2, Q[2], 28, 3.7, 3.7, 0.8); } }
    if (DEPOT_INTERIOR) { for (x = [60.6, 32.6]) wall_x(Q[0] + x, Q[2] + 1.2, Q[2] + 26.8, 0.6, 15, Q[2] + 9); paint("doors") { fbox(Q[0] + 36, Q[2] + 2, 0.6, 7, 23, 2.8); for (i = [0 : 3]) fbox(Q[0] + 6 + 5 * i, Q[2] + 3, 0.6, 3, 3, 2 + i % 2); } } }
paint("platform") fbox(-GAP - 90, 44, -0.1, GAP + 90 + 120, 20, 0.35);
