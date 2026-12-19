// =====================================================================
//  MILWAUKEE ROAD - KITTITAS, WASH. SUBSTATION No. 23 (1919)
//  Coast Division (Columbia River sub-division) electrification:
//  100 kV AC from the power companies in, 3,000 V DC out to the trolley
//  through Westinghouse motor-generator sets (2,000 kW each, 3 ultimate).
//  Razed 1974-80; only a concrete slab is left beside the Kittitas depot.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE KIT for review.
//
//  KNOWN
//   - Number 23, Kittitas, Wash., photographed 1919 (Rails Unlimited list).
//   - Journal of Electricity, 1 Apr 1919: the Coast substations are brick,
//     tar-and-gravel flat roofs (two snow-belt exceptions: Cle Elum, Hyak),
//     "T-shaped with a 50 by 84 foot high-tension room in the rear and a
//     40 by 60 foot room in front for the motor generator set".
//   - Elec. Ry. Journal, 22 Jun 1918: Westinghouse equipment at Taunton,
//     Doris and Kittitas; 3 units ultimate at Kittitas; electrolytic
//     lightning arresters on the roof.
//   - Photos 1976-78 (brownlg34 on Flickr, album "MILWAUKEEScape - THE
//     SUBSTATIONS"): tall flat-roofed rear block, lower front wing toward the
//     track, brick pilasters with recessed panels, tall lower windows and a
//     row of small upper windows above a belt course, stone coping, steel
//     frame with insulators on the rear roof, three outdoor transformer tanks
//     and a lattice take-off tower beside the rear block. Stands W of the
//     depot, N of the main line, with three operator bungalows behind it.
//  ESTIMATE (check against photos / ICC valuation drawings - TDQ)
//   - Which way the 84 ft and 60 ft walls face (here both run along the
//     track, front wing centred), all heights (rear 36 ft, front 26 ft to
//     the coping), belt-course heights, pier spacing, window sizes and
//     counts, door places, roof steel and outdoor yard layout, brick colour.
//
//  Stand-alone kit file (no includes, no BOSL2).
//  x along the track (x = 0 WEST end), y = 0 town (north) side, track +y.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART  "all"         assembled model in colour (PAINT = "" or one paint)
//        "wall"        print piece WALL (0-6), PIECE, ROW - laid flat, face up
//        "roof"        roof slab ROOM 0 rear / 1 front, PIECE
//        "roofsteel"   rooftop insulator frame       (print 1)
//        "arrester"    electrolytic lightning arrester (print 6)
//        "transformer" outdoor transformer tank       (print 3)
//        "tower"       lattice take-off tower         (print 1)
//        "chimney"     brick chimney                  (print 1)
//        interior (SHOW_INTERIOR / SHOW_ROOF in the "all" view):
//        "floor"       floor slab ROOM 0 rear / 1 front, PIECE
//        "mgset"       motor-generator set            (print 2)
//        "mgpad"       empty foundation, third set    (print 1)
//        "crane"       overhead travelling crane      (print 1)
//        "board"       slate operating board          (print 1)
//        "gallery"     control gallery, benchboard, stair (print 1)
//        "breaker"     type GA oil circuit breaker    (print 5)
//        "busframe"    high-tension bus structure     (print 1)
//        "cellwall"    transformer cell barrier wall  (print 4)
//        "transformer_in" indoor transformer          (print 3)
//        "list"        echo the list of print pieces for this SCALE/BED
// =====================================================================
SCALE = 29;
PART  = "all";
WALL  = 0;
PIECE = 0;
ROW   = 0;
ROOM  = 0;
BED   = 250;        // longest piece your printer takes, mm
SHOW_YARD     = true;   // outdoor transformers and tower in the "all" view
SHOW_INTERIOR = false;  // floors and equipment inside both rooms in the "all" view
SHOW_ROOF     = true;   // false = roof off, to look inside
PAINT = "";

COL_BRICK = "#8C4A36";   // estimate: dark red pressed brick (photos)
COL_STONE = "#B9B2A3";   // concrete coping, sills, lintels
COL_FOUND = "#A8A398";
COL_SASH  = "#3B3D3C";
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_DOOR  = "#5B4128";
COL_ROOF  = "#4A4744";   // tar and gravel
COL_STEEL = "#5E6266";
COL_INSUL = "#7A4E32";   // brown glazed porcelain
COL_TANK  = "#6B7068";
COL_MACH  = "#3E4A3F";   // Westinghouse machinery green (estimate)
COL_FLOOR = "#9C978C";   // concrete floor
COL_SLATE = "#2E3133";   // slate switchboard panels
COL_COPPER= "#B0703C";
PAINTS = [["brick", COL_BRICK], ["stone", COL_STONE], ["foundation", COL_FOUND], ["sash", COL_SASH],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["roof", COL_ROOF], ["steel", COL_STEEL],
          ["insulator", COL_INSUL], ["tank", COL_TANK], ["machine", COL_MACH], ["floor", COL_FLOOR], ["slate", COL_SLATE], ["copper", COL_COPPER]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }

function ft(v) = v * 304.8 / SCALE;
T  = SCALE >= 80 ? 1.6 : SCALE >= 40 ? 2.4 : 3.2;     // printed wall thickness, mm
SASH_T = max(ft(0.12), 0.5);                          // sash depth, mm
BAR    = max(ft(0.17), 0.45);                         // muntin width, mm

// ---------------- building (feet) ----------------
HT_L = 84; HT_W = 50; HT_H = 36;          // rear high-tension room (known 84 x 50; height estimate)
MG_X0 = 12; MG_L = 60; MG_W = 40; MG_H = 26;   // front motor-generator room (known 60 x 40; height, place estimate)
PARAPET = 2.5;                             // roof surface below top of coping
FND  = 2.0;                                // concrete foundation showing above grade
PP = 0.67; PW = 2.0;                       // pilaster: proud, width
WT_H = 1.0; WT_P = PP + 0.15;              // brick water table
BELT_P = 0.35;                             // belt course proud
CORN_H = 1.5; CORN_P = PP + 0.1;           // corbelled cornice under the coping
COP_H = 0.75; COP_P = PP + 0.3;            // concrete coping

// window rows [w, sill, h]
LO_HT = [6, 4, 15];    UP_HT = [6, 24, 7];    BELT_HT = 22;
LO_MG = [6, 4, 11];    UP_MG = [6, 18.5, 4.5]; BELT_MG = 17;
CLR   = [5, 27.5, 5];  // clerestory over the front-wing roof

function bays(L, n) = [for (i = [0 : n]) [i * L / n, 0]];
function bayc(L, n, i) = (i + 0.5) * L / n;
function win(u, s) = [u, 0, s[0], s[1], s[2]];
function two(L, n) = [for (i = [0 : n - 1]) each [win(bayc(L, n, i), LO_HT), win(bayc(L, n, i), UP_HT)]];
function twomg(L, n, skip = -1) = [for (i = [0 : n - 1]) if (i != skip) each [win(bayc(L, n, i), LO_MG), win(bayc(L, n, i), UP_MG)]];

// wall: [name, n, ox, oy, L, H, trimStart, trimEnd, ext, piers[[u,z0]], watertable[[a,b]], belt_z, belt[[a,b]], openings]
//   n: outward normal 0 = -y (town), 1 = +x (east), 2 = +y (track), 3 = -x (west)
//   openings [u, type, w, sill, h]  type 0 window, 1 big wood doors, 2 personnel door
WALLS = [
  ["HT rear (town side)", 0, 0, 0, HT_L, HT_H, 0, 0, 1, bays(HT_L, 7), [[0, HT_L]], BELT_HT, [[0, HT_L]], two(HT_L, 7)],
  ["HT west end", 3, 0, 0, HT_W, HT_H, 1, 1, 0, bays(HT_W, 4), [[0, HT_W]], BELT_HT, [[0, HT_W]], two(HT_W, 4)],
  ["HT east end", 1, HT_L, 0, HT_W, HT_H, 1, 1, 0, bays(HT_W, 4), [[0, HT_W]], BELT_HT, [[0, HT_W]],
      [win(bayc(HT_W, 4, 0), LO_HT), [HT_W / 2, 1, 10, 0, 14], win(bayc(HT_W, 4, 3), LO_HT),
       for (i = [0 : 3]) win(bayc(HT_W, 4, i), UP_HT)]],
  ["HT track side", 2, 0, HT_W, HT_L, HT_H, 0, 0, 1,
      [[0, 0], [HT_L, 0], for (u = [MG_X0 : 12 : MG_X0 + MG_L]) [u, MG_H]],
      [[0, MG_X0 - WT_P - 0.1], [MG_X0 + MG_L + WT_P + 0.1, HT_L]], BELT_HT,
      [[0, MG_X0 - WT_P - 0.1], [MG_X0 + MG_L + WT_P + 0.1, HT_L]],
      [win(MG_X0 / 2, LO_HT), win(MG_X0 / 2, UP_HT), win(HT_L - MG_X0 / 2, LO_HT), win(HT_L - MG_X0 / 2, UP_HT),
       for (i = [0 : 4]) win(MG_X0 + 6 + 12 * i, CLR), [MG_X0 + 4, 2, 4, 0, 8.5]]],
  ["MG west side", 3, MG_X0, HT_W, MG_W, MG_H, 0, 1, 0, bays(MG_W, 3), [[0, MG_W]], BELT_MG, [[0, MG_W]], twomg(MG_W, 3)],
  ["MG east side", 1, MG_X0 + MG_L, HT_W, MG_W, MG_H, 0, 1, 0, bays(MG_W, 3), [[0, MG_W]], BELT_MG, [[0, MG_W]],
      [each twomg(MG_W, 3, 1), [bayc(MG_W, 3, 1), 2, 4, 0, 8.5], win(bayc(MG_W, 3, 1), UP_MG)]],
  ["MG track front", 2, MG_X0, HT_W + MG_W, MG_L, MG_H, 0, 0, 1, bays(MG_L, 5), [[0, MG_L]], BELT_MG, [[0, MG_L]],
      [each twomg(MG_L, 5, 2), [MG_L / 2, 1, 12, 0, 16]]]
];

// ---------------- one wall, in its own frame (mm): u along, v up, w out ----------------
module wall_body(W) {
    L = ft(W[4]); H = ft(W[5]); ts = W[6] * T; te = W[7] * T;
    paint("foundation") translate([ts, 0, -T]) cube([L - ts - te, ft(FND), T]);
    paint("brick") translate([ts, ft(FND), -T]) cube([L - ts - te, H - ft(FND) - ft(COP_H), T]);
}
module ubox(a, b, v0, v1, p, e0 = 0, e1 = 0) translate([ft(a - e0), ft(v0), 0]) cube([ft(b - a + e0 + e1), ft(v1 - v0), ft(p)]);
module wall_proud(W) {
    Lf = W[4]; Hf = W[5]; ext = W[8];
    function ee(x, e) = (ext == 1 && (x <= 0.001 || x >= Lf - 0.001)) ? e : 0;
    paint("brick") {
        for (p = W[9]) {
            u = p[0]; z0 = max(p[1], FND);
            a = u <= 0.001 ? -ext * PP : u >= Lf - 0.001 ? Lf - PW : u - PW / 2;
            b = u <= 0.001 ? PW : u >= Lf - 0.001 ? Lf + ext * PP : u + PW / 2;
            ubox(a, b, z0, Hf - COP_H, PP);
        }
        for (r = W[10]) ubox(r[0], r[1], FND, FND + WT_H, WT_P, ee(r[0], WT_P), ee(r[1], WT_P));
        for (r = W[12]) ubox(r[0], r[1], W[11], W[11] + 0.6, PP + BELT_P, ee(r[0], PP + BELT_P), ee(r[1], PP + BELT_P));
        for (k = [0 : 2]) ubox(0, Lf, Hf - COP_H - CORN_H + k * 0.5, Hf - COP_H, PP - 0.2 + k * 0.15,
                               ee(0, PP - 0.2 + k * 0.15), ee(Lf, PP - 0.2 + k * 0.15));
    }
    // concrete coping on the parapet: full wall thickness plus the overhang
    paint("stone") translate([0, 0, -T]) ubox(0, Lf, Hf - COP_H, Hf, 0, ee(0, COP_P), ee(Lf, COP_P));
    paint("stone") ubox(0, Lf, Hf - COP_H, Hf, COP_P, ee(0, COP_P), ee(Lf, COP_P));
}
module wall_coping_core(W) paint("stone") {
    ts = W[6] * T; te = W[7] * T;
    translate([ts, ft(W[5] - COP_H), -T]) cube([ft(W[4]) - ts - te, ft(COP_H), T]);
}
module opening_cut(o) translate([ft(o[0] - o[2] / 2), ft(o[3]), -T - 1]) cube([ft(o[2]), ft(o[4]), ft(3) + T + 2]);
module sash(o, glass) {
    w = ft(o[2]); h = ft(o[4]);
    cols = max(2, round(o[2] / 1.5)); rows = max(2, round(o[4] / 1.4));
    translate([ft(o[0] - o[2] / 2), ft(o[3]), -T]) {
        paint("sash") {
            for (i = [0 : cols]) translate([min(max(i * w / cols - BAR / 2, 0), w - BAR), 0, 0]) cube([BAR, h, SASH_T]);
            for (j = [0 : rows]) translate([0, min(max(j * h / rows - BAR / 2, 0), h - BAR), 0]) cube([w, BAR, SASH_T]);
        }
        if (glass) paint("glass") translate([0, 0, SASH_T * 0.4]) cube([w, h, 0.2]);
    }
}
module door_leaf(o) {
    w = ft(o[2]); h = ft(o[4]); d = max(ft(0.25), 0.8);
    translate([ft(o[0] - o[2] / 2), ft(o[3]), -T]) {
        paint("doors") difference() {
            cube([w, h, d]);
            n = round(o[2] / 0.5);
            for (i = [1 : n - 1]) translate([i * w / n - 0.15, -1, d - 0.25]) cube([0.3, h + 2, 1]);
        }
        paint("doors") {
            for (z = [0.1, 0.5, 0.9]) translate([0, h * z - ft(0.3), d]) cube([w, ft(0.6), max(ft(0.1), 0.3)]);
            if (o[1] == 1) translate([w / 2 - ft(0.15), 0, d]) cube([ft(0.3), h, max(ft(0.1), 0.3)]);
        }
    }
}
module trims(o) paint("stone") {
    translate([ft(o[0] - o[2] / 2 - 0.4), ft(o[3] - 0.45), 0]) cube([ft(o[2] + 0.8), ft(0.45), ft(PP + 0.3)]);   // sill
    translate([ft(o[0] - o[2] / 2 - 0.3), ft(o[3] + o[4]), 0]) cube([ft(o[2] + 0.6), ft(0.9), ft(PP + 0.05)]); // lintel
    if (o[1] == 2) translate([ft(o[0] - o[2] / 2 - 1), 0, 0]) cube([ft(o[2] + 2), ft(FND - 0.5), ft(4)]);     // step
}
module wall_local(W, glass = true) {
    ops = W[13];
    difference() {
        union() { wall_body(W); wall_proud(W); wall_coping_core(W); }
        for (o = ops) if (o[1] != 2 || true) opening_cut(o);
    }
    for (o = ops) {
        if (o[1] == 0) sash(o, glass); else door_leaf(o);
        if (o[1] == 0 || o[1] == 2) trims(o);
        else paint("steel") translate([ft(o[0] - o[2] / 2 - 0.5), ft(o[3] + o[4]), 0]) cube([ft(o[2] + 1), ft(1), ft(PP + 0.1)]);
    }
}
function wm(W) = let(ox = ft(W[2]), oy = ft(W[3]))
    W[1] == 0 ? [[1, 0, 0, ox], [0, 0, -1, oy], [0, 1, 0, 0], [0, 0, 0, 1]] :
    W[1] == 2 ? [[1, 0, 0, ox], [0, 0, 1, oy], [0, 1, 0, 0], [0, 0, 0, 1]] :
    W[1] == 3 ? [[0, 0, -1, ox], [1, 0, 0, oy], [0, 1, 0, 0], [0, 0, 0, 1]] :
                [[0, 0, 1, ox], [1, 0, 0, oy], [0, 1, 0, 0], [0, 0, 0, 1]];

// ---------------- print splitting ----------------
// cut points along a wall: greedy over pier centres so each piece fits BED
function qsort(a) = len(a) <= 1 ? a : let(p = a[0], r = [for (i = [1 : len(a) - 1]) a[i]])
    concat(qsort([for (x = r) if (x < p) x]), [p], qsort([for (x = r) if (x >= p) x]));
function piers_u(W) = qsort([for (p = W[9]) p[0]]);
function greedy(us, lim, i = 0, acc = [0]) =
    i >= len(us) ? acc :
    let(last = acc[len(acc) - 1],
        fits = [for (k = [i : len(us) - 1]) if (ft(us[k] - last) + 2 * ft(COP_P) <= lim) k],
        nxt = len(fits) == 0 ? i : fits[len(fits) - 1])
    us[nxt] >= us[len(us) - 1] - 0.001 ? concat(acc, [us[len(us) - 1]]) : greedy(us, lim, nxt + 1, concat(acc, [us[nxt]]));
function cuts(W) = let(us = piers_u(W)) greedy([for (u = us) if (u > 0.001) u], BED);
function nrows(W) = ceil(ft(W[5]) / BED);
module wall_piece(W, piece, row) {
    c = cuts(W); n = len(c) - 1; r = nrows(W);
    a = ft(c[piece]) - (piece == 0 ? ft(3) : 0);
    b = ft(c[piece + 1]) + (piece == n - 1 ? ft(3) : 0);
    v0 = row == 0 ? -1 : ft(W[5]) * row / r; v1 = row == r - 1 ? ft(W[5]) + 1 : ft(W[5]) * (row + 1) / r;
    translate([-a, -v0 + (row == 0 ? -1 : 0), T]) intersection() {
        wall_local(W, false);
        translate([a, v0, -T - 1]) cube([b - a, v1 - v0, ft(4) + T + 2]);
    }
}

// ---------------- roofs ----------------
ROOFS = [[T, ft(HT_L) - 2 * T, T, ft(HT_W) - 2 * T, HT_H], [ft(MG_X0) + T, ft(MG_L) - 2 * T, ft(HT_W), ft(MG_W) - T, MG_H]];
function rgrid(R) = [ceil(R[1] / BED), ceil(R[3] / BED)];
module roof_slab(R) {
    paint("roof") translate([R[0], R[2], ft(R[4] - PARAPET) - T]) cube([R[1], R[3], T]);
}
module roof_piece(k, piece) {
    R = ROOFS[k]; g = rgrid(R); ix = piece % g[0]; iy = floor(piece / g[0]);
    dx = R[1] / g[0]; dy = R[3] / g[1];
    translate([-R[0] - ix * dx, -R[2] - iy * dy, -ft(R[4] - PARAPET) + T]) intersection() {
        roof_slab(R);
        translate([R[0] + ix * dx, R[2] + iy * dy, -1]) cube([dx, dy, ft(R[4]) + 2]);
    }
}
module roof_hatch() paint("roof") fbox(70, 36, HT_H - PARAPET, 4, 4, 2.5);
module fbox(x, y, z, l, w, h) translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]);

// ---------------- details ----------------
module insulator(h = 3, r = 0.6) paint("insulator") {
    cylinder(r = ft(r * 0.45), h = ft(h), $fn = 10);
    for (z = [0.4 : 0.6 : h - 0.2]) translate([0, 0, ft(z)]) cylinder(r1 = ft(r), r2 = ft(r * 0.5), h = ft(0.3), $fn = 14);
}
module stick(a, b, s = 0.5) hull() { translate(a) cube(ft(s), center = true); translate(b) cube(ft(s), center = true); }
module roofsteel() {   // insulator frame on the rear roof (14 ft tall, 20 x 10 ft): incoming 100 kV
    S = max(0.5, 1.6 * 87 / SCALE / 3.48);
    paint("steel") for (x = [0, 20], y = [0, 10]) fbox(x, y, 0, S, S, 14);
    paint("steel") for (y = [0, 10]) { fbox(-1, y, 13, 22 + S, S, S); fbox(-1, y, 8, 22 + S, S, S); }
    paint("steel") for (x = [0, 20]) fbox(x, 0, 13, S, 10 + S, S);
    for (y = [0, 10], i = [0 : 2]) translate([ft(2 + 8 * i), ft(y + S / 2), ft(13 + S)]) insulator(3);
    paint("steel") fbox(-1, -1, -0.3, 23, 12.5, 0.3);   // base plate (glue to roof)
}
module arrester() {   // electrolytic (aluminium-cell) arrester: tank with stacked cones (estimate)
    paint("tank") { cylinder(r = ft(1.6), h = ft(4), $fn = 24); translate([0, 0, ft(4)]) cylinder(r1 = ft(1.6), r2 = ft(1.2), h = ft(0.6), $fn = 24); }
    translate([0, 0, ft(4.6)]) insulator(3, 0.7);
}
module transformer() {   // outdoor oil transformer, 2,500 kVA class (shape estimate)
    paint("tank") {
        cylinder(r = ft(3.5), h = ft(11), $fn = 40);
        translate([0, 0, ft(11)]) cylinder(r1 = ft(3.7), r2 = ft(3.0), h = ft(0.8), $fn = 40);
        for (a = [0 : 30 : 330]) rotate(a) translate([ft(3.3), -ft(0.25), ft(1)]) cube([ft(0.6), ft(0.5), ft(9)]);
    }
    paint("foundation") translate([-ft(4.5), -ft(4.5), -ft(0.5)]) cube([ft(9), ft(9), ft(0.5)]);
    for (a = [0, 120, 240]) rotate(a) translate([ft(1.6), 0, ft(11.8)]) insulator(3.5, 0.7);
}
module tower() {   // lattice take-off / dead-end tower, 12 x 20 ft base, 40 ft (estimate)
    H = 40; Lx = 12; Ly = 20; S = 0.6;
    paint("steel") {
        for (x = [0, Lx], y = [0, Ly]) fbox(x, y, 0, S, S, H);
        for (z = [0 : 8 : H - 8]) {
            for (y = [0, Ly]) { stick([ft(0), ft(y), ft(z)], [ft(Lx), ft(y), ft(z + 8)], S * 0.6); stick([ft(Lx), ft(y), ft(z)], [ft(0), ft(y), ft(z + 8)], S * 0.6); }
            for (x = [0, Lx]) { stick([ft(x), ft(0), ft(z)], [ft(x), ft(Ly), ft(z + 8)], S * 0.6); stick([ft(x), ft(Ly), ft(z)], [ft(x), ft(0), ft(z + 8)], S * 0.6); }
            fbox(0, 0, z + 8, Lx + S, S, S); fbox(0, Ly, z + 8, Lx + S, S, S);
        }
        fbox(-6, 0, H - 2, Lx + 12, S, S); fbox(-6, Ly, H - 2, Lx + 12, S, S);   // cross arms
        fbox(-6, 0, H - 2, S, Ly + S, S);  fbox(Lx + 6, 0, H - 2, S, Ly + S, S);
    }
    for (x = [-5, Lx / 2, Lx + 5], y = [0, Ly]) translate([ft(x), ft(y + S / 2), ft(H - 2 - 4)]) insulator(4, 0.7);
    paint("foundation") for (x = [0, Lx], y = [0, Ly]) fbox(x - 1, y - 1, -0.5, 2.6, 2.6, 1.5);
}
module chimney() paint("brick") { fbox(0, 0, 0, 3, 3, 8); paint("stone") fbox(-0.3, -0.3, 8, 3.6, 3.6, 0.5); }
// ---------------- interior (all estimates, from the 1918 ERJ equipment description) ----------------
// Westinghouse set: 2,800 hp 14-pole synchronous motor between two 1,000 kW 1,500 V DC generators,
// an exciter on each end. Set axis along y (across the room), centred on its own origin.
module mgset() paint("machine") {
    fbox(-6, -13, 0, 12, 26, 1.2);                                    // bedplate
    translate([0, 0, ft(6.2)]) rotate([90, 0, 0]) {
        cylinder(r = ft(4.8), h = ft(5), center = true, $fn = 48);    // motor
        for (sd = [-1, 1]) {
            translate([0, 0, sd * ft(6.8)]) cylinder(r = ft(4.0), h = ft(5), center = true, $fn = 48);   // generators
            translate([0, 0, sd * ft(11)]) cylinder(r = ft(1.6), h = ft(2.2), center = true, $fn = 28);  // exciters
        }
        cylinder(r = ft(0.6), h = ft(24), center = true, $fn = 16);   // shaft
    }
    for (y = [-9.3, -3.4, 3.4, 9.3]) fbox(-2.6, y - 0.9, 1.2, 5.2, 1.8, 2.4);   // bearing pedestals
    for (sd = [-1, 1]) fbox(-5.5, sd * 6.8 - 2, 0, 1, 4, 5);          // brush rigging guard (estimate)
}
module mgpad() paint("floor") fbox(-6.5, -13.5, 0, 13, 27, 1);       // foundation left for the third set
// overhead travelling crane: runway girders on the long walls, bridge spanning y
module crane() {
    paint("steel") {
        for (y = [1, MG_W - 3]) fbox(1, y, 19, MG_L - 2 - 2 * T * SCALE / 304.8, 1.2, 1.4);   // runways
        for (dx = [0, 4]) fbox(26 + dx, 0.5, 20.4, 1, MG_W - 2, 1.8);                         // bridge girders
        fbox(25.5, 14, 22.2, 6, 6, 1.4);                                                       // trolley
    }
    paint("machine") translate([ft(28.5), ft(17), ft(13)]) { cylinder(r = ft(0.15), h = ft(9), $fn = 8); sphere(r = ft(0.7), $fn = 12); }
}
// operating board along the back wall of the MG room, with the control gallery above it
module board() {
    paint("slate") fbox(0, 0, 0, 40, 1.2, 7.5);
    paint("steel") fbox(0, 1.2, 0, 40, 0.3, 0.6);
    for (i = [0 : 19]) {
        paint("copper") for (z = [5.6, 6.4]) translate([ft(1 + 2 * i), ft(1.2), ft(z)]) rotate([-90, 0, 0]) cylinder(r = ft(0.35), h = ft(0.3), $fn = 16);  // meters
        paint("steel") fbox(0.7 + 2 * i, 1.2, 3.2, 0.6, 0.7, 0.6);       // switch handles
    }
}
module gallery() {   // deck 8 ft deep at 11 ft, posts, railing, benchboard; stair down at the east end
    paint("steel") {
        fbox(0, 0, 11, 44, 8, 0.5);
        for (x = [0, 14.5, 29, 43.5]) fbox(x, 7.5, 0, 0.5, 0.5, 11);
        fbox(0, 7.6, 14.2, 44, 0.25, 0.25); fbox(0, 7.6, 12.8, 44, 0.2, 0.2);
        for (x = [0, 4, 8, 12, 16, 20, 24, 28, 32, 36, 40, 43.7]) fbox(x, 7.6, 11.4, 0.2, 0.2, 3.0);
        for (k = [0 : 10]) fbox(44 + k * 0.9, 0.5, 11 - k, 0.9, 3, 0.3);   // stair treads
        fbox(44, 0.5, 0, 9.9, 0.3, 11.5);
    }
    paint("slate") for (i = [0 : 3]) translate([ft(4 + 10 * i), ft(3), ft(11.5)]) {
        cube([ft(7), ft(2.5), ft(2.6)]);
        translate([0, ft(0.1), ft(2.4)]) rotate([-35, 0, 0]) cube([ft(7), ft(1.6), ft(0.3)]);
    }
}
module breaker() {   // Westinghouse type GA oil circuit breaker, 3 tanks on a frame (shape estimate)
    paint("steel") { fbox(-4, -1.5, 0, 8, 3, 0.4); fbox(-4, -1.5, 8, 8, 3, 1.2); for (x = [-4, 3.6]) fbox(x, -1.5, 0, 0.4, 3, 8); }
    paint("tank") for (x = [-2.6, 0, 2.6]) translate([ft(x), 0, ft(2)]) cylinder(r = ft(1.1), h = ft(6), $fn = 24);
    for (x = [-2.6, 0, 2.6], sd = [-0.4, 0.4]) translate([ft(x + sd), 0, ft(9.2)]) insulator(2.4, 0.45);
    paint("machine") fbox(4, -0.8, 5, 1.2, 1.6, 2.5);   // operating mechanism
}
module busframe() {   // steel bus structure over the breakers: two bents 12 ft apart, bus bars along x
    paint("steel") {
        for (x = [0 : 14 : 70], y = [0, 12]) fbox(x, y, 0, 0.6, 0.6, 22);
        for (y = [0, 12]) fbox(0, y, 21.4, 70.6, 0.6, 0.6);
        for (x = [0 : 14 : 70]) fbox(x, 0, 21.4, 0.6, 12.6, 0.6);
    }
    for (x = [0 : 14 : 70], y = [3, 6, 9]) translate([ft(x + 0.3), ft(y), ft(18)]) rotate([180, 0, 0]) insulator(2.5, 0.5);
    paint("copper") for (y = [3, 6, 9]) fbox(0, y - 0.15, 15.2, 70.6, 0.3, 0.3);
}
module cellwall() paint("brick") { fbox(0, 0, 0, 1, 15, 12); }   // brick barrier between transformer cells
module transformer_in() {   // indoor transformer in its cell (outdoor shape without the pad)
    paint("tank") {
        cylinder(r = ft(3.5), h = ft(11), $fn = 40);
        translate([0, 0, ft(11)]) cylinder(r1 = ft(3.7), r2 = ft(3.0), h = ft(0.8), $fn = 40);
        for (a = [0 : 30 : 330]) rotate(a) translate([ft(3.3), -ft(0.25), ft(1)]) cube([ft(0.6), ft(0.5), ft(9)]);
    }
    for (a = [0, 120, 240]) rotate(a) translate([ft(1.6), 0, ft(11.8)]) insulator(3.5, 0.7);
}
FLOORS = [[T, ft(HT_L) - 2 * T, T, ft(HT_W) - 2 * T, FND], [ft(MG_X0) + T, ft(MG_L) - 2 * T, ft(HT_W), ft(MG_W) - T, FND]];
module floor_slab(R) paint("floor") translate([R[0], R[2], ft(R[4]) - T]) cube([R[1], R[3], T]);
module floor_piece(k, piece) {
    R = FLOORS[k]; g = rgrid(R); ix = piece % g[0]; iy = floor(piece / g[0]);
    dx = R[1] / g[0]; dy = R[3] / g[1];
    translate([-R[0] - ix * dx, -R[2] - iy * dy, -ft(R[4]) + T]) intersection() {
        floor_slab(R);
        translate([R[0] + ix * dx, R[2] + iy * dy, -1]) cube([dx, dy, ft(R[4]) + 2]);
    }
}
module interior() {
    for (R = FLOORS) floor_slab(R);
    // motor-generator room (x 12..72, y 50..90): two sets installed, pad for the third
    for (i = [0 : 2]) translate([ft(MG_X0 + 12 + 18 * i), ft(HT_W + 25.5), ft(FND)]) if (i < 2) mgset(); else mgpad();
    translate([ft(MG_X0), ft(HT_W), ft(FND)]) crane();
    translate([ft(MG_X0 + 8), ft(HT_W), ft(FND)]) board();
    translate([ft(MG_X0 + 6), ft(HT_W), ft(FND)]) gallery();
    // high-tension room (x 0..84, y 0..50): transformer cells on the town wall, breakers under the bus
    for (i = [0 : 3]) translate([ft(20 + 15 * i), ft(0), ft(FND)]) cellwall();
    for (i = [0 : 2]) translate([ft(28 + 15 * i), ft(8), ft(FND)]) transformer_in();
    for (i = [0 : 4]) translate([ft(14 + 14 * i), ft(31), ft(FND)]) breaker();
    translate([ft(7), ft(25), ft(FND)]) busframe();
}

// ---------------- assembled ----------------
module assembled() {
    for (W = WALLS) multmatrix(wm(W)) wall_local(W, true);
    if (SHOW_ROOF) {
        for (R = ROOFS) roof_slab(R);
        roof_hatch();
        translate([ft(56), ft(8), ft(HT_H - PARAPET)]) roofsteel();
        for (i = [0 : 5]) translate([ft(24 + (i % 3) * 5), ft(14 + floor(i / 3) * 6), ft(HT_H - PARAPET)]) arrester();
        translate([ft(5), ft(42), ft(HT_H - PARAPET)]) chimney();
    }
    if (SHOW_YARD) {
        for (i = [0 : 2]) translate([ft(54 + 11 * i), -ft(12), 0]) transformer();
        translate([ft(HT_L + 14), ft(12), 0]) tower();
        paint("foundation") fbox(-2, -24, -0.4, HT_L + 34, 24, 0.4);   // yard slab (estimate)
    }
    if (SHOW_INTERIOR) interior();
}

// ---------------- parts list ----------------
module list_parts() {
    echo(str("Kittitas Substation No. 23 kit, SCALE 1:", SCALE, ", BED ", BED, " mm, wall ", T, " mm"));
    for (i = [0 : len(WALLS) - 1]) let(W = WALLS[i], c = cuts(W))
        echo(str("WALL ", i, " ", W[0], ": ", len(c) - 1, " piece(s) x ", nrows(W), " row(s), ",
                 round(ft(W[4])), " x ", round(ft(W[5])), " mm, cuts at ", c, " ft"));
    for (k = [0 : 1]) echo(str("FLOOR ", k, ": ", rgrid(FLOORS[k])[0] * rgrid(FLOORS[k])[1], " piece(s)"));
    for (k = [0 : 1]) echo(str("ROOF ", k, ": ", rgrid(ROOFS[k])[0] * rgrid(ROOFS[k])[1], " piece(s), ",
                               round(ROOFS[k][1]), " x ", round(ROOFS[k][3]), " mm"));
}

if (PART == "all") assembled();
else if (PART == "wall") wall_piece(WALLS[WALL], PIECE, ROW);
else if (PART == "roof") roof_piece(ROOM, PIECE);
else if (PART == "roofsteel") roofsteel();
else if (PART == "arrester") arrester();
else if (PART == "transformer") transformer();
else if (PART == "tower") tower();
else if (PART == "chimney") chimney();
else if (PART == "mgset") mgset();
else if (PART == "floor") floor_piece(ROOM, PIECE);
else if (PART == "mgpad") mgpad();
else if (PART == "crane") crane();
else if (PART == "board") board();
else if (PART == "gallery") gallery();
else if (PART == "breaker") breaker();
else if (PART == "busframe") busframe();
else if (PART == "cellwall") cellwall();
else if (PART == "transformer_in") transformer_in();
else if (PART == "list") list_parts();
