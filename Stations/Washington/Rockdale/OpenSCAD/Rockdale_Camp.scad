// =====================================================================
//  MILWAUKEE ROAD - ROCKDALE, WASH. (west portal of the Snoqualmie Tunnel)
//  Railroad camp and section buildings at Rockdale, about 1912-1915, while the
//  Chicago, Milwaukee & Puget Sound built the 11,890 ft Snoqualmie Tunnel
//  (opened 24 Jan 1915). Rib Side Works, 9 Dec 2026 (batch 4 item 8).
//
//  SOURCES
//   - Photo WWAMP1984 "Rockdale CM&PS Ry" (Cascade Rail Foundation, Walt Ainsworth
//     collection, PNR Archive; also on milwelectric.org): bunk-house row on the hillside,
//     the long low boiler / compressor house with its tall stack, a small gable shed,
//     a tank house up the line, narrow-gauge spoil tracks and the highline trestle.
//   - PNR Archive Plat011899 / Plat011900: 1918 station map, Line Segment 397 (BN-era copy,
//     notes to 1964): oil tank, transformer, steam-pipe line, 103 ft turntable at 13+66,
//     "Cont. Telegraph Co." pole line. NO building outlines are drawn, so every building
//     here is placed and sized from the photo.
//   - Google Earth (Jul 2026 imagery): the yard flat west of the portal is open ground now.
//   - MPL MilwRoad has no Rockdale item (searched 9 Dec 2026); Flickr has no railroad-era
//     photo of a Rockdale depot or section house.
//
//  EVERY SIZE IS AN ESTIMATE, scaled from the one photo with a 7 ft door and ~10 ft storeys.
//  Interiors are ESTIMATES from usual practice (camp bunk house, boiler and air-compressor
//  plant for the tunnel drills, tool house, water tank house).
//
//  BLDG: "bunk_long"   two-storey bunk house with mess hall and kitchen below, gallery in front
//        "bunk_gable"  two-storey gable-front bunk house (three stand in a row in the photo)
//        "compressor"  boiler and air-compressor house with coal annex, roof monitor, 80 ft stack
//        "shed"        small gable shed (fitted out as the section tool house)
//        "tank"        water tank house
//        "scene"       all of them placed roughly as in the photo (PART "all" only)
//  x = along the ridge, y = 0 the FRONT side, feet. SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" = assembled and coloured; kit parts (each laid flat for printing):
//        "wall_front", "wall_back", "end_left" (x = 0), "end_right", "roof" (gable: print 2;
//        hip: print 1), "base" (sill deck and posts), "interior" (ground floor and fittings),
//        "upper_floor" (two-storey buildings and the tank deck; lifts out), "chimney",
//        "gallery_deck", "gallery_front", "gallery_roof" (bunk houses),
//        "stack", "monitor", "annex_wall_front", "annex_wall_back", "annex_end_left",
//        "annex_roof", "annex_interior" (compressor house).
//  INTERIOR 1 = draw the interior. CUT 0 = whole, 1 = roof off, 2 = walls cut 7 ft above the
//  top floor, 3 = walls cut 7.5 ft above the ground floor and the upper floor taken out.
//  SECTION 0 = every piece of a part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE    = 87;
BLDG     = "bunk_long";
PART     = "all";
SECTION  = 0;
BED      = 240;
INTERIOR = 1;
CUT      = 0;
PAINT    = "";
KIT      = PART != "all";
$drop    = 0;          // extra post length below grade (the scene sets it for buildings on the hillside)

// ---- colours (ESTIMATE: unpainted, weathered board, tar-paper roofs) ----
PAINTS = [["walls", "#7A6A58"], ["whitewash", "#D9D6CC"], ["trim", "#5A4C3E"], ["roof", "#3C3A38"],
          ["glass", "#BFD6E0"], ["sash", "#4A4038"], ["doors", "#5E4E3E"], ["foundation", "#8C8478"],
          ["posts", "#5C4E40"], ["chimney", "#8E4A36"], ["iron", "#2B2B2B"], ["brick", "#8E4A36"],
          ["floor", "#9C7A52"], ["lining", "#A8916E"], ["furniture", "#6B4A2E"], ["bedding", "#8E8C7E"],
          ["coal", "#1C1C1C"], ["water", "#2E4650"]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }
function ft(v) = v * 304.8 / SCALE;
module FT() scale(304.8 / SCALE) children();

TW  = 0.5;                                    // wall thickness, ft
T   = 0.45;                                   // roof thickness
GROOVE = max(0.05, 0.2 * SCALE / 304.8);      // board groove depth (at least 0.2 mm)
BAT = max(0.08, 0.3 * SCALE / 304.8);         // batten / trim relief (at least 0.3 mm)
MUN = max(0.12, 0.35 * SCALE / 304.8);        // sash bar width (at least 0.35 mm)

// ---- building records ------------------------------------------------------------------------
//  [0 name, 1 L, 2 W, 3 FLR floor above grade, 4 S2 upper floor (0 none), 5 PLATE above grade,
//   6 R rise per ft, 7 OV eave, 8 RAKE, 9 siding (0 board and batten, 1 vertical board),
//   10 roof (0 gable, 1 hip), 11 windows [u, side, w, h, sill], 12 doors [u, side, w, h, kind],
//   13 chimneys [x], 14 gallery [side, depth, roof z] or [], 15 sides not drawn, 16 wall paint]
//  side 0 front (y = 0), 1 back, 2 left end (x = 0), 3 right end. u is measured along the wall
//  as seen from outside, from its left corner. door kind 0 board door, 1 big sliding door.
WW = 2.5; WH = 4.5;                           // bunk-house sash (2 over 2)
function wrow(side, us, sill, w = WW, h = WH) = [for (u = us) [u, side, w, h, sill]];
BUNK_LONG = let(L = 96, W = 30, F = 3, S = 13) ["bunk_long", L, W, F, S, F + 19.5, 5 / 12, 1.5, 1.0, 0, 0,
    concat(wrow(0, [6 : 12 : 90], S + 3), wrow(1, [6 : 12 : 90], S + 3),
           wrow(0, [12, 20, 42, 54, 78, 88], F + 3), wrow(1, [14, 34, 62, 82], F + 3),
           wrow(2, [W / 2 - 6, W / 2 + 6], S + 3), wrow(3, [W / 2 - 6, W / 2 + 6], S + 3),
           wrow(2, [W / 2 + 7], F + 3), wrow(3, [W / 2 - 7], F + 3)),
    [[30, 0, 3, 7, 0], [66, 0, 3, 7, 0], [W / 2 - 4, 2, 3, 7, 0], [W / 2 + 4, 3, 3, 7, 0]],
    [10, 86], [0, 8, S + 0.4], [], "walls"];
BUNK_GABLE = let(L = 44, W = 24, F = 3, S = 13) ["bunk_gable", L, W, F, S, F + 19, 7 / 12, 1.0, 1.0, 0, 0,
    concat(wrow(2, [W / 2 - 6, W / 2, W / 2 + 6], S + 3), wrow(2, [W / 2 - 7, W / 2 + 7], F + 3),
           wrow(0, [8, 18, 28, 38], S + 3), wrow(1, [6, 16, 26, 36], S + 3),
           wrow(0, [12, 32], F + 3), wrow(1, [12, 32], F + 3), wrow(3, [W / 2 - 5, W / 2 + 5], S + 3)),
    [[W / 2, 2, 3, 7, 0], [W / 2, 3, 3, 7, 0]],
    [L - 8], [2, 6, S + 0.4], [], "walls"];
COMPRESSOR = let(L = 140, W = 44) ["compressor", L, W, 0.5, 0, 16, 4 / 12, 1.5, 1.0, 1, 0,
    concat(wrow(0, [for (u = [10 : 10 : 130]) if (u != 70) u], 6, 3, 6), wrow(1, [10 : 10 : 130], 6, 3, 6),
           wrow(3, [8, W - 8], 6, 3, 6)),
    [[70, 0, 8, 10, 1], [W / 2, 3, 12, 13, 1], [W / 2, 2, 4, 7.5, 0]],
    [], [], [], "walls"];
ANNEX = let(L = 30, W = 44) ["annex", L, W, 0.5, 0, 10, 2 / 12, 1.0, 1.0, 1, 0,
    concat(wrow(0, [9, 22], 5, 3, 4), wrow(1, [8, 22], 5, 3, 4)),
    [[W / 2, 2, 10, 9, 1]], [], [], [3], "walls"];
SHED = ["shed", 22, 16, 1.0, 0, 11, 6 / 12, 1.0, 0.75, 0, 0,
    [[11, 0, 2.5, 3.5, 4.5], [11, 1, 2.5, 3.5, 4.5]], [[8, 2, 4, 7, 0]], [], [], [], "whitewash"];
TANK = ["tank", 20, 20, 0.5, 14, 32, 6 / 12, 1.5, 1.5, 0, 1,
    [[10, 1, 2, 3, 6], [10, 2, 2, 3, 20], [10, 3, 2, 3, 20], [10, 0, 2, 3, 22]], [[6, 0, 3, 7, 0]],
    [], [], [], "walls"];
ANNEX_X = -30;                                 // annex sits against the compressor house left end

function rec(b) = b == "bunk_long" ? BUNK_LONG : b == "bunk_gable" ? BUNK_GABLE : b == "compressor" ? COMPRESSOR
                : b == "annex" ? ANNEX : b == "shed" ? SHED : TANK;
function A(d) = atan(d[6]);
function RT(d) = T / cos(A(d));
function RIDGE(d) = d[5] + RT(d) + d[6] * d[2] / 2;     // top of the roof at the ridge
function VB(d) = max(0, d[3] - 1);                       // bottom of the walls (on the sill deck)
function TOPF(d) = d[4] > 0 ? d[4] : d[3];               // top floor
function flen(d, s) = s < 2 ? d[1] : d[2];
function EH(d) = d[5] + (d[10] == 0 ? d[6] * d[2] / 2 : 0); // end wall height

// ---- wall frame: u along the wall, v up, outside face at w = 0, inside +w ----------------------
module face(d, s) {
    L = d[1]; W = d[2];
    if (s == 0) multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0]]) children();
    if (s == 1) multmatrix([[-1, 0, 0, L], [0, 0, -1, W], [0, 1, 0, 0]]) children();
    if (s == 2) multmatrix([[0, 0, 1, 0], [-1, 0, 0, W], [0, 1, 0, 0]]) children();
    if (s == 3) multmatrix([[0, 0, -1, L], [1, 0, 0, 0], [0, 1, 0, 0]]) children();
}
// outline of a wall: long sides run between the end walls, ends are full width with the gable
module wall_shape(d, s) {
    len = flen(d, s); vb = VB(d); P = d[5];
    if (s < 2) polygon([[TW, vb], [len - TW, vb], [len - TW, P], [TW, P]]);
    else if (d[10] == 0) polygon([[0, vb], [len, vb], [len, P], [len / 2, P + d[6] * len / 2], [0, P]]);
    else polygon([[0, vb], [len, vb], [len, P], [0, P]]);
}
function wins(d, s)  = [for (o = d[11]) if (o[1] == s) o];
function doors(d, s) = [for (o = d[12]) if (o[1] == s) o];
function dbot(d, o) = o[4] == 1 ? 0.5 : d[3];
module openings(d, s, grow = 0) {
    for (o = wins(d, s))  translate([o[0] - o[2] / 2 - grow, o[4] - grow, -5]) cube([o[2] + 2 * grow, o[3] + 2 * grow, 10]);
    for (o = doors(d, s)) translate([o[0] - o[2] / 2 - grow, dbot(d, o), -5]) cube([o[2] + 2 * grow, o[3] + grow, 10]);
}
module wall(d, s) {
    len = flen(d, s); vb = VB(d); P = d[5]; gab = s >= 2 && d[10] == 0;
    paint(d[16]) difference() {
        union() {
            linear_extrude(TW) wall_shape(d, s);
            if (d[9] == 0) intersection() {                                    // battens
                for (u = [0.5 : 1.0 : len - 0.2]) translate([u - 0.12, vb, -BAT]) cube([0.24, 60, BAT + 0.01]);
                translate([0, 0, -1]) linear_extrude(2) wall_shape(d, s);
            }
        }
        if (d[9] == 1) for (u = [0.5 : 0.5 : len - 0.2]) translate([u - 0.025, vb - 1, -0.01]) cube([0.05, 60, GROOVE]);
        openings(d, s);
    }
    paint("trim") difference() {
        union() {
            for (o = wins(d, s)) translate([o[0] - o[2] / 2 - 0.35, o[4] - 0.35, -BAT - 0.1]) {
                difference() { cube([o[2] + 0.7, o[3] + 0.7, BAT + 0.1]); translate([0.35, 0.35, -1]) cube([o[2], o[3], 3]); }
                translate([-0.1, -0.05, -0.1]) cube([o[2] + 0.9, 0.3, BAT + 0.2]);              // sill
            }
            for (o = doors(d, s)) translate([o[0] - o[2] / 2 - 0.4, dbot(d, o), -BAT - 0.1])
                difference() { cube([o[2] + 0.8, o[3] + 0.4, BAT + 0.1]); translate([0.4, -1, -1]) cube([o[2], o[3] + 1, 3]); }
            for (u = s < 2 ? [TW, len - TW - 0.5] : [0, len - 0.5]) translate([u, vb, -BAT - 0.05]) cube([0.5, P - vb, BAT + 0.05]);  // corner boards
            if (!gab) translate([s < 2 ? TW : 0, P - 0.7, -BAT - 0.05]) cube([s < 2 ? len - 2 * TW : len, 0.7, BAT + 0.05]);  // frieze
            for (o = doors(d, s)) if (o[4] == 1) translate([o[0] - o[2] - 0.5, dbot(d, o) + o[3] + 0.4, -BAT - 0.25])
                cube([2 * o[2] + 1, 0.35, BAT + 0.25]);                                                                  // slider track
        }
        if (s < 2) for (x = [-5, len - TW]) translate([x, -50, -5]) cube([5 + TW, 200, 10]);
    }
    // doors in the openings (recessed); big sliders hang outside on their track
    for (o = doors(d, s)) paint("doors") difference() {
        if (o[4] == 1) translate([o[0] - o[2] / 2, dbot(d, o), -BAT - 0.3]) cube([o[2], o[3] + 0.3, 0.2]);
        else translate([o[0] - o[2] / 2, dbot(d, o), 0.15]) cube([o[2], o[3], TW - 0.25]);
        for (u = [0.5 : 0.5 : o[2] - 0.2]) translate([o[0] - o[2] / 2 + u - 0.03, dbot(d, o) - 1, o[4] == 1 ? -BAT - 0.4 : 0.1])
            cube([0.06, o[3] + 2, GROOVE + 0.05]);
    }
    // sash (2 over 2) at the inside face; glass only in the assembled model
    for (o = wins(d, s)) translate([o[0] - o[2] / 2, o[4], 0]) {
        paint("sash") translate([0, 0, TW - 0.12]) difference() {
            union() {
                cube([o[2], o[3], 0.12]);
            }
            for (i = [0, 1], j = [0, 1]) {
                pw = (o[2] - 2 * 0.2 - MUN) / 2; ph = (o[3] - 2 * 0.2 - MUN) / 2;
                translate([0.2 + i * (pw + MUN), 0.2 + j * (ph + MUN), -1]) cube([pw, ph, 3]);
            }
        }
        if (!KIT) paint("glass") translate([0, 0, TW - 0.2]) cube([o[2], o[3], 0.04]);
    }
}
module walls(d) for (s = [0 : 3]) if (len([for (k = d[15]) if (k == s) 1]) == 0) face(d, s) wall(d, s);

// ---- roofs -------------------------------------------------------------------------------------
module roof_panel(d, Lr, S) {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [3 : 3 : S - 0.3]) translate([-1, v, T - GROOVE]) cube([Lr + 2, 0.06, 1]);    // roll laps
    }
    paint("trim") {
        translate([0, S - 0.15, -0.45]) cube([Lr, 0.15, 0.45]);                                 // fascia
        for (u = [0, Lr - 0.2]) translate([u, 0, -0.5]) cube([0.2, S, 0.5]);                  // barge boards
    }
}
function MS(d) = (d[2] / 2 + d[7]) / cos(A(d));
function MLR(d) = d[1] + 2 * d[8];
module roof_place(d, s) translate([-d[8], d[2] / 2, RIDGE(d)]) mirror([0, s ? 0 : 1, 0]) rotate([-A(d), 0, 0]) translate([0, 0, -T]) children();
module hip_roof(d) {
    L = d[1]; W = d[2]; o = d[7]; z0 = d[5]; h = d[6] * (min(L, W) / 2 + o) + T;
    paint("roof") polyhedron(points = [[-o, -o, z0 - d[6] * 0], [L + o, -o, z0], [L + o, W + o, z0], [-o, W + o, z0],
                                       [L / 2, W / 2, z0 + h]],
                             faces = [[0, 1, 4], [1, 2, 4], [2, 3, 4], [3, 0, 4], [3, 2, 1, 0]]);
}
module roof(d) {
    if (d[10] == 0) for (s = [0, 1]) roof_place(d, s) roof_panel(d, MLR(d), MS(d));
    else hip_roof(d);
}
// chimney astride the ridge, cut below the roof
module chimney(d, x) {
    W = d[2]; top = RIDGE(d) + 3;
    paint("chimney") difference() {
        union() { translate([x - 1, W / 2 - 1, RIDGE(d) - 2.5]) cube([2, 2, top - RIDGE(d) + 2.5]);
                  translate([x - 1.2, W / 2 - 1.2, top - 0.4]) cube([2.4, 2.4, 0.4]); }
        translate([x - 3, 0, 0]) rotate([90, 0, 90]) linear_extrude(6)
            polygon([[W / 2 - 8, -10], [W / 2 + 8, -10], [W / 2 + 8, RIDGE(d) - d[6] * 8], [W / 2, RIDGE(d)], [W / 2 - 8, RIDGE(d) - d[6] * 8]]);
    }
}

// ---- sill deck on posts (buildings off the ground) -------------------------------------------
module base(d) {
    L = d[1]; W = d[2]; vb = VB(d);
    if (vb > 0) {
        paint("posts") {
            translate([0, 0, vb - 0.6]) cube([L, W, 0.6]);
            for (x = [0.5 : (L - 1) / round((L - 1) / 8) : L - 0.4], y = [0.5 : (W - 1) / round((W - 1) / 8) : W - 0.4])
                translate([x - 0.4, y - 0.4, -$drop]) cube([0.8, 0.8, vb - 0.5 + $drop]);
        }
        if (!KIT) for (s = [0 : 3]) for (o = doors(d, s)) if (o[4] == 0 && !(len(d[14]) && d[14][0] == s))
            face(d, s) paint("posts") let(n = round(d[3] / 0.6)) for (k = [0 : n - 1])           // steps (stripwood in the kit)
                translate([o[0] - o[2] / 2 - 0.5, 0, -(n - k) * 0.85]) cube([o[2] + 1, (k + 1) * d[3] / n, (n - k) * 0.85 + 0.01]);
    } else paint("foundation") translate([-0.2, -0.2, -0.3]) cube([d[1] + 0.4, d[2] + 0.4, 0.3 + 0.02]);
}

// ---- gallery (deck on posts, railing, shed roof) -------------------------------------------
module gallery_deck(d) let(g = d[14], len = flen(d, g[0]), D = g[1], F = d[3]) {
    paint("floor") difference() {
        translate([0, F - 0.4, -D]) cube([len, 0.4, D]);
        for (w = [-D + 0.5 : 0.5 : -0.2]) translate([-1, F - GROOVE, w]) cube([len + 2, 1, 0.04]);
    }
    paint("posts") {
        for (u = [0.4 : (len - 0.8) / round((len - 0.8) / 8) : len]) translate([u - 0.4, -$drop, -D + 0.1]) cube([0.8, F - 0.4 + $drop, 0.8]);
        translate([0, F - 1.0, -D]) cube([len, 0.6, 0.4]);                                                   // edge beam
    }
}
module gallery_front(d) let(g = d[14], len = flen(d, g[0]), D = g[1], F = d[3]) paint("posts") {
    gap = [len / 2 - 3, len / 2 + 3];                                                                 // opening at the steps
    for (u = [0.4 : (len - 0.8) / round((len - 0.8) / 8) : len]) translate([u - 0.3, F, 0]) cube([0.6, g[2] - F - 0.05, 0.6]);
    for (v = [F + 0.4, F + 3.3]) for (seg = [[0.4, gap[0]], [gap[1], len - 0.4]])
        translate([seg[0], v, 0.1]) cube([seg[1] - seg[0], 0.3, 0.4]);
    for (seg = [[0.4, gap[0]], [gap[1], len - 0.4]]) for (u = [seg[0] + 0.6 : 0.8 : seg[1] - 0.3])
        translate([u - 0.08, F + 0.4, 0.2]) cube([0.16, 3.0, 0.2]);                                    // pickets
    translate([0.1, g[2] - 0.7, 0]) cube([len - 0.2, 0.7, 0.6]);                                      // plate
}
GR = 3 / 12;
module gallery_roof_slab(d) let(g = d[14], len = flen(d, g[0]), D = g[1]) paint("roof")
    cube([len + 1, (D + 1.2) / cos(atan(GR)), 0.35]);
module gallery(d) let(g = d[14]) if (len(g)) face(d, g[0]) {
    gallery_deck(d);
    if (!KIT) gallery_steps(d);
    translate([0, 0, -g[1] + 0.2]) gallery_front(d);
    if (CUT == 0) gallery_roof_place(d);
}
// gallery roof in the wall frame: from the wall at the roof height, sloping out and down
module gallery_roof_place(d) let(g = d[14]) translate([-0.5, g[2], 0])
    multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, -1, 0, 0]]) rotate([-atan(GR), 0, 0]) gallery_roof_slab(d);
module gallery_steps(d) let(g = d[14], len = flen(d, g[0]), D = g[1], F = d[3], n = round(F / 0.6)) paint("posts")
    for (k = [0 : n - 1]) translate([len / 2 - 3, 0, -D - (n - k) * 0.65]) cube([6, (k + 1) * F / n, (n - k) * 0.65 + 0.01]);

// ---- furniture (feet, world coordinates of the building) -------------------------------------
module bunk(x, y, z, rot = 0) translate([x, y, z]) rotate([0, 0, rot]) {
    paint("furniture") { for (i = [0, 1], j = [0, 1]) translate([i * 6.25, j * 2.75, 0]) cube([0.25, 0.25, 5.6]);
                         for (h = [1.1, 4.1]) translate([0, 0, h]) cube([6.5, 3, 0.2]); }
    paint("bedding") for (h = [1.3, 4.3]) translate([0.3, 0.2, h]) cube([5.9, 2.6, 0.4]);
}
module table_benches(x, y, z, len) translate([x, y, z]) paint("furniture") {
    translate([0, 0, 2.4]) cube([len, 2.6, 0.15]);
    for (u = [0.3, len - 0.6]) translate([u, 0.9, 0]) cube([0.3, 0.8, 2.4]);
    for (yy = [-1.4, 3.0]) { translate([0, yy, 1.4]) cube([len, 1.0, 0.12]);
        for (u = [0.3, len - 0.6]) translate([u, yy + 0.3, 0]) cube([0.3, 0.4, 1.4]); }
}
module stove(x, y, z, ztop) paint("iron") translate([x, y, z]) {
    for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
    translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.4, $fn = 24);
    cylinder(r = 0.22, h = ztop - z, $fn = 12);
}
module range_(x, y, z) translate([x, y, z]) { paint("iron") { cube([6, 3, 2.8]); translate([5, 1.2, 0]) cylinder(r = 0.25, h = 9, $fn = 12); }
    paint("furniture") translate([0, -3.4, 0]) cube([8, 2.6, 3]); }
module boiler(x, y) translate([x, y, 0.5]) {                    // horizontal return-tube boiler in its brick setting
    paint("brick") difference() { cube([18, 8, 8]); translate([-1, 4, 8]) rotate([0, 90, 0]) cylinder(r = 3, h = 20, $fn = 32); }
    paint("iron") { translate([-0.2, 4, 8]) rotate([0, 90, 0]) cylinder(r = 3, h = 18.4, $fn = 32);
        translate([-0.3, 0.8, 0.8]) cube([0.3, 6.4, 5]); translate([1, 4, 10.5]) cylinder(r = 0.6, h = 3, $fn = 16); }
}
module compressor(x, y) translate([x, y, 0.5]) {                // duplex steam-driven air compressor (ESTIMATE)
    paint("foundation") cube([18, 7, 1.5]);
    paint("iron") {
        for (j = [1.6, 5.4]) { translate([1, j, 3.4]) rotate([0, 90, 0]) cylinder(r = 1.6, h = 5.5, $fn = 24);
                               translate([7, j, 3.4]) rotate([0, 90, 0]) cylinder(r = 1.2, h = 4.5, $fn = 20);
                               translate([11, j - 0.4, 1.5]) cube([5, 0.8, 2.2]); }
        translate([16, 3.5, 5]) rotate([90, 0, 0]) cylinder(r = 4.5, h = 0.7, center = true, $fn = 40);  // flywheel
        translate([15.5, 1, 4.6]) rotate([-90, 0, 0]) cylinder(r = 0.4, h = 5, $fn = 12);
    }
}
module receiver(x, y) paint("iron") translate([x, y, 0.5]) { cylinder(r = 2, h = 12, $fn = 28); translate([0, 0, 12]) sphere(r = 2, $fn = 28); }
module generator(x, y) translate([x, y, 0.5]) {
    paint("foundation") cube([12, 5, 1.2]);
    paint("iron") { translate([0.5, 0.8, 1.2]) cube([6, 3.4, 4]); translate([9.5, 2.5, 3.6]) rotate([0, 90, 0]) cylinder(r = 2.2, h = 2.4, center = true, $fn = 28); }
}
module workbench(x, y, z, len, rot = 0) translate([x, y, z]) rotate([0, 0, rot]) paint("furniture") {
    translate([0, 0, 2.8]) cube([len, 2.5, 0.2]);
    for (u = [0.2, len - 0.5]) for (v = [0.2, 2]) translate([u, v, 0]) cube([0.3, 0.3, 2.8]);
    translate([0, 2.3, 3]) cube([len, 0.15, 3]);
}
module barrel(x, y, z) paint("furniture") translate([x, y, z]) cylinder(r = 1, h = 2.9, $fn = 20);
module partition(d, x, z0, z1, doory) paint("lining") difference() {
    translate([x - 0.2, TW, z0]) cube([0.4, d[2] - 2 * TW, z1 - z0]);
    translate([x - 1, doory - 1.5, z0 - 0.1]) cube([2, 3, 7.1]);
}

// ---- interiors ---------------------------------------------------------------------------------
module floor_deck(d, z) paint("floor") difference() {
    translate([TW + 0.01, TW + 0.01, z - 0.6]) cube([d[1] - 2 * TW - 0.02, d[2] - 2 * TW - 0.02, 0.6]);
    for (u = [TW + 0.5 : 0.5 : d[1] - TW]) translate([u, -1, z - GROOVE]) cube([0.04, d[2] + 2, 1]);
}
module ground_fit(d) {
    L = d[1]; W = d[2]; F = d[3]; S = d[4]; nm = d[0];
    if (nm != "compressor" && nm != "annex" && nm != "tank") floor_deck(d, F);
    if (S > 0 && nm != "tank") paint("posts") for (x = [12 : 12 : L - 6]) translate([x - 0.4, W / 2 - 0.4, F]) cube([0.8, 0.8, S - 0.6 - F]);
    if (S > 0 && nm != "tank") paint("posts") translate([TW, W / 2 - 0.5, S - 1.4]) cube([L - 2 * TW, 1, 0.8]);   // girder
    if (nm == "bunk_long") {                                // kitchen 0-24, mess hall 24-96
        partition(d, 24, F, S - 1.4, W / 2 + 4);
        range_(2, W - TW - 3.2, F);  paint("furniture") translate([TW + 0.1, TW + 0.2, F]) cube([2.4, 10, 3]);
        barrel(6, 3, F); barrel(8.2, 3, F);
        for (x = [28 : 16 : 80]) for (y = [4.5, W - 7.1]) table_benches(x, y, F, 12);
        stove(56, W / 2 + 2.2, F, S - 0.6);
    }
    if (nm == "bunk_gable") {                               // foreman's room at the front, bunks behind
        partition(d, 14, F, S - 1.4, W / 2);
        for (x = [17 : 7.5 : L - 7]) { bunk(x, TW + 0.2, F); bunk(x, W - TW - 3.2, F); }
        paint("furniture") { translate([2, TW + 0.3, F]) cube([4, 2.4, 2.6]); }
        bunk(TW + 0.2 + 6.5, W - TW - 3.2, F, 0);
        stove(9, W / 2 + 3, F, S - 0.6);
    }
    if (nm == "compressor") {                               // boiler room 0-40, engine room 40-140
        paint("floor") translate([TW, TW, 0]) cube([L - 2 * TW, W - 2 * TW, 0.5]);
        partition(d, 40, 0.5, d[5], W / 2);
        for (k = [0 : 2]) boiler(10, 4 + k * 12.5);
        paint("iron") translate([28.2, 4, 11]) cube([1.2, 34, 2]);                                      // breeching to the stack
        for (k = [0, 1]) compressor(50 + k * 26, 6);
        for (k = [0, 1]) receiver(56 + k * 26, W - 6);
        generator(104, 6);
        paint("lining") translate([L - TW - 0.6, 12, 2]) cube([0.5, 10, 7]);                           // switchboard
        workbench(110, W - TW - 2.6, 0.5, 14);
        paint("iron") for (k = [0 : 3]) translate([92 + k * 3, W - 10, 0.5]) cube([2, 2, 1.2 + k]);   // drill steel racks
    }
    if (nm == "annex") paint("floor") translate([TW, TW, 0]) cube([L - TW, W - 2 * TW, 0.5]);
    if (nm == "annex") paint("coal") hull() { translate([2, 2, 0.5]) cube([26, 30, 0.1]); translate([8, 8, 0.5]) cube([14, 18, 5]); }
    if (nm == "shed") {                                     // tool house fittings
        workbench(L - TW - 2.6, 3, F, 9, 90);
        paint("furniture") translate([TW + 0.1, TW + 0.1, F + 3]) cube([L - 2 * TW - 0.2, 0.3, 3.5]);   // tool board
        paint("iron") for (u = [2 : 1.2 : L - 3]) translate([u, TW + 0.45, F + 3.3]) cube([0.15, 0.15, 3]);
        barrel(3, W - 2.5, F); barrel(5.4, W - 2.5, F);
        paint("iron") translate([10, 7, F]) { cube([5, 4, 0.3]); for (i = [0.6, 4.4]) translate([i - 0.4, -0.3, 0.3]) rotate([-90, 0, 0]) cylinder(r = 0.9, h = 0.2, $fn = 16); }  // push car
    }
    if (nm == "tank") {
        paint("foundation") translate([TW, TW, 0]) cube([L - 2 * TW, W - 2 * TW, 0.5]);
        paint("posts") for (x = [3, L - 3.8], y = [3, W - 3.8]) translate([x, y, 0.5]) cube([0.8, 0.8, S - 0.6 - 0.5]);
        paint("iron") translate([L / 2 - 1.5, W / 2 - 1.5, 0.5]) { cube([3, 3, 2.5]); translate([1.5, 1.5, 2.5]) cylinder(r = 0.3, h = S - 3.1, $fn = 12); }
    }
}
module upper_fit(d) {
    L = d[1]; W = d[2]; S = d[4]; nm = d[0];
    floor_deck(d, S);
    if (nm == "bunk_long") {
        for (x = [3 : 7.5 : L - 8]) { bunk(x, TW + 0.2, S); bunk(x, W - TW - 3.2, S); }
        for (x = [L / 3, 2 * L / 3]) stove(x, W / 2, S, d[5] - 0.2);
        paint("posts") for (x = [3 : 15 : L - 3]) translate([x, W / 2 + 2.5, S]) cube([0.5, 0.5, 0.01 + 0.5]);
    }
    if (nm == "bunk_gable") {
        for (x = [2 : 7.5 : L - 8]) { bunk(x, TW + 0.2, S); bunk(x, W - TW - 3.2, S); }
        stove(L / 2, W / 2, S, d[5] - 0.2);
    }
    if (nm == "tank") paint("furniture") difference() {
        union() { translate([L / 2, W / 2, S]) cylinder(r = 8.5, h = 14, $fn = 48);
                  translate([L / 2, W / 2, S]) for (z = [2 : 3 : 13]) translate([0, 0, z]) cylinder(r = 8.65, h = 0.25, $fn = 48); }
        translate([L / 2, W / 2, S + 0.6]) cylinder(r = 8.1, h = 20, $fn = 48);
    }
    if (nm == "tank") paint("water") translate([L / 2, W / 2, S + 0.6]) cylinder(r = 8.1, h = 12, $fn = 48);
}

// ---- compressor house extras: stack, roof monitor ----------------------------------------------
STACK = [6, 22, 80, 3.5];                        // x, y, top above grade, square side (ESTIMATE)
module stack() paint("iron") {
    translate([STACK[0] - STACK[3] / 2, STACK[1] - STACK[3] / 2, 8]) cube([STACK[3], STACK[3], STACK[2] - 8]);
    for (z = [20 : 15 : STACK[2] - 5]) translate([STACK[0] - STACK[3] / 2 - 0.15, STACK[1] - STACK[3] / 2 - 0.15, z]) cube([STACK[3] + 0.3, STACK[3] + 0.3, 0.4]);
}
module guys() if (!KIT) paint("iron") for (a = [45 : 90 : 315])
    hull() { translate([STACK[0], STACK[1], STACK[2] - 6]) sphere(r = 0.06, $fn = 4);
             translate([STACK[0] + 55 * cos(a), STACK[1] + 55 * sin(a), 0]) sphere(r = 0.06, $fn = 4); }
MON = [20, 120, 8, 3];                            // x0, x1, width, louver height (ESTIMATE)
module monitor_solid(d) {
    W = d[2]; z0 = RIDGE(d) - 0.5; hw = MON[2] / 2;
    translate([MON[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(MON[1] - MON[0])
        polygon([[W / 2 - hw, z0 - 0.5], [W / 2 + hw, z0 - 0.5], [W / 2 + hw, z0 + MON[3]],
                 [W / 2, z0 + MON[3] + d[6] * hw]]);
}
module monitor(d) {
    W = d[2]; z0 = RIDGE(d) - 0.5;
    paint("walls") difference() {
        monitor_solid(d);
        for (x = [MON[0] + 1 : 1 : MON[1] - 1], y = [W / 2 - MON[2] / 2 - 1, W / 2 + MON[2] / 2 - 0.1])
            translate([x - 0.4, y, z0 + 0.4]) cube([0.8, 1.1, MON[3] - 0.8]);
    }
    paint("trim") for (x = [MON[0] + 1 : 1 : MON[1] - 1]) for (y = [W / 2 - MON[2] / 2 + 0.05, W / 2 + MON[2] / 2 - 0.3])
        translate([x - 0.4, y, z0 + 0.4]) for (k = [0 : 0.5 : MON[3] - 1.2]) translate([0, 0, k]) cube([0.8, 0.25, 0.12]);
}

// ---- assembly ----------------------------------------------------------------------------------
function CZ(d) = CUT == 3 ? d[3] + 7.5 : TOPF(d) + 7;
module building_body(d, interior = true) {
    walls(d);
    if (interior && INTERIOR) { ground_fit(d); if (d[4] > 0 && CUT != 3) upper_fit(d); }
    gallery(d);
}
module building(d) {
    if (CUT >= 2) intersection() { building_body(d); translate([-30, -30, -5]) cube([d[1] + 60, d[2] + 60, CZ(d) + 5]); }
    else building_body(d);
    base(d);
    if (CUT == 0) { roof(d); for (x = d[13]) chimney(d, x); }
}
module compressor_house() {
    building(COMPRESSOR);
    translate([ANNEX_X, 0, 0]) building(ANNEX);
    if (CUT == 0) { monitor(COMPRESSOR); stack(); guys(); }
}
module one(b) {
    if (b == "compressor") compressor_house();
    else building(rec(b));
}
// hillside behind the camp (ESTIMATE): grade rises 0.4 ft per ft beyond y = 80 (render_rockdale.py draws the same slope).
// The bunk houses stand with their back sills at grade and their fronts on stilts, as in the photo.
function HILL(y) = max(0, 0.4 * (y - 80));
module scene() FT() {
    one("compressor");
    translate([-70, 92, HILL(122) - 3]) let($drop = 30) one("bunk_long");
    for (k = [0 : 2]) let(y0 = 95 + k * 4) translate([60 + k * 30, y0, HILL(y0 + 44) - 3]) rotate([0, 0, 90])
        translate([0, -BUNK_GABLE[2], 0]) let($drop = 30) one("bunk_gable");
    translate([185, 62, 0]) rotate([0, 0, -10]) one("shed");
    translate([235, 120, HILL(120)]) one("tank");
}

// ---- kit: lay parts flat and cut them to the print bed ------------------------------------------
module tiles(ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(BLDG, " ", PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), -1]) cube([ft(ex / nx), ft(ey / ny), 2000]);
                }
    }
}
// a wall laid flat, outside face up, inside face on the bed
module flat_wall(d, s) let(u0 = s < 2 ? TW : 0, len = flen(d, s) - 2 * u0, vb = VB(d))
    tiles(len, EH(d) - vb + 0.3) FT() translate([-u0, -vb, 0]) multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, -1, TW]]) wall(d, s);
module kit_bldg(d, p) {
    L = d[1]; W = d[2];
    if (p == "wall_front") flat_wall(d, 0);
    if (p == "wall_back")  flat_wall(d, 1);
    if (p == "end_left")   flat_wall(d, 2);
    if (p == "end_right")  flat_wall(d, 3);
    if (p == "roof" && d[10] == 0) tiles(MLR(d), MS(d)) FT() translate([0, MS(d), T]) rotate([180, 0, 0]) roof_panel(d, MLR(d), MS(d));
    if (p == "roof" && d[10] == 1) tiles(L + 2 * d[7], W + 2 * d[7]) FT() translate([d[7], d[7], -d[5]]) hip_roof(d);
    if (p == "base") tiles(L, W) FT() translate([0, W, VB(d) > 0 ? VB(d) : 0.02]) rotate([180, 0, 0]) base(d);
    if (p == "interior") tiles(L - 2 * TW, W - 2 * TW) FT() translate([-TW, -TW, -(d[3] >= 1 ? d[3] - 0.6 : 0)]) ground_fit(d);
    if (p == "upper_floor" && d[4] > 0) tiles(L - 2 * TW, W - 2 * TW) FT() translate([-TW, -TW, -(d[4] - 0.6)]) upper_fit(d);
    if (p == "chimney" && len(d[13])) FT() translate([0, 0, RIDGE(d) + 3]) rotate([180, 0, 0]) translate([-d[13][0], -W / 2, 0]) chimney(d, d[13][0]);
    if (len(d[14])) let(g = d[14], fl = flen(d, g[0])) {
        if (p == "gallery_deck") tiles(fl, g[1] + 0.2) FT() multmatrix([[1, 0, 0, 0], [0, 0, 1, g[1] + 0.1], [0, -1, 0, d[3]]]) gallery_deck(d);
        if (p == "gallery_front") tiles(fl, g[2]) FT() gallery_front(d);
        if (p == "gallery_roof") tiles(fl + 1, (g[1] + 1.2) / cos(atan(GR))) FT() gallery_roof_slab(d);
    }
}
module kit() {
    d = rec(BLDG);
    if (BLDG == "compressor" && len(PART) > 6 && chr([for (i = [0 : 5]) ord(PART[i])]) == "annex_")
        kit_bldg(ANNEX, chr([for (i = [6 : len(PART) - 1]) ord(PART[i])]));
    else kit_bldg(d, PART);
    if (BLDG == "compressor" && PART == "stack") tiles(STACK[2] - 8, STACK[3] + 0.6) FT()
        translate([0, 0, STACK[3] + 0.3]) rotate([0, 90, 0])
            translate([-STACK[0] + STACK[3] / 2 + 0.15, -STACK[1] + STACK[3] / 2 + 0.15, -8]) stack();
    if (BLDG == "compressor" && PART == "monitor") tiles(MON[1] - MON[0], MON[3] + 3) FT()
        translate([-MON[0], -(RIDGE(COMPRESSOR) - 1), COMPRESSOR[2] / 2 + MON[2] / 2]) rotate([-90, 0, 0]) monitor(COMPRESSOR);
}

if (BLDG == "scene") scene();
else if (PART == "all") FT() one(BLDG);
else kit();
d0 = rec(BLDG == "scene" ? "bunk_long" : BLDG);
if (BLDG != "scene") echo(str("Rockdale ", BLDG, " at 1:", SCALE, ": ", round(ft(d0[1])), " x ", round(ft(d0[2])), " mm footprint, ridge ",
         round(ft(RIDGE(d0))), " mm"));
