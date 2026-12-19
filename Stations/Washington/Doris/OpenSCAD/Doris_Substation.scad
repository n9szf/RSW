// =====================================================================
//  MILWAUKEE ROAD - DORIS, WASH. SUBSTATION (No. 22, number not confirmed) (1919)
//  Coast Division (Columbia River sub-division) electrification, on the
//  climb from the Columbia River bridge at Beverly up Boylston Hill, a remote
//  spot in Kittitas County (Doris siding, GNIS 46.8676 N, 120.0098 W).
//  100 kV AC in, 3,000 V DC out through Westinghouse motor-generator sets.
//  Razed after 1974-80 abandonment; the foundation is said to remain on a
//  curve of the old grade (now the Palouse to Cascades Trail).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE KIT for review.
//
//  KNOWN
//   - Elec. Ry. Journal, 22 Jun 1918: Westinghouse equipment at Taunton,
//     Doris and Kittitas "practically the same" in each; Doris and Kittitas
//     ultimately three units, 6,000 kW (each unit a 2,800 hp 14-pole
//     synchronous motor driving two 1,000 kW 1,500 V generators in series);
//     one 2,500 kVA outdoor shell transformer per set; electrolytic
//     lightning arresters on the roof.
//   - Journal of Electricity, 1 Apr 1919: the Coast substations are brick,
//     tar-and-gravel flat roofs (except Cle Elum and Hyak), "T-shaped with a
//     50 by 84 foot high-tension room in the rear and a 40 by 60 foot room in
//     front for the motor generator set".
//   - Cascade Rail Foundation (milwelectric.org Boylston tour page): Doris was
//     "a remote and lonely spot"; the operator's family lived in the bungalow
//     next door. r67northern blog (2008): foundation still on a curve.
//   - Photos: Flickr brownlg34 album "MILWAUKEEScape - THE SUBSTATIONS",
//     "DORIS substation, SADDLE MTS" and "In a COAST WINTER at DORIS
//     Substation" (1970s).
//  ESTIMATE (wall details follow the Kittitas kit framework; check against
//  the photos and any ICC valuation drawing - TDQ)
//   - Plan read from the 1976 photos: tall HT room (50 x 84) at the railroad-
//     west end with its long side away from the track; lower MG wing (60 x 40)
//     running east, flush with the track side; one-storey control room with
//     the trolley feeder frame on the wing's track side. This differs from the
//     centred-T Kittitas kit; check against the photos (TDQ).
//   - Heights (HT 44 ft, MG 32 ft, control room 15 ft), the bay counts, all
//     window and door sizes, roof steel, transformer yard and brick colour.
//     Doris brick reads lighter and redder than Kittitas in the photos.
//   - Site: slab SW of the grade (Google Earth 2024, 46.8669 N, 120.0100 W);
//     track distances and curve radius in PART "site" are estimates.
//   - The number 22 is inferred from the series 21 Taunton - 28 Tacoma Jct.
//
//  Stand-alone kit file (no includes, no BOSL2).
//  x along the track (x = 0 railroad-WEST end), y = 0 back side, track +y.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART  "all"         assembled model in colour (PAINT = "" or one paint)
//        "wall"        print piece WALL (0-6), PIECE, ROW - laid flat, face up
//        "roof"        roof slab ROOM 0 rear / 1 front, PIECE
//        "roofsteel"   rooftop insulator frame       (print 1)
//        "arrester"    electrolytic lightning arrester (print 6)
//        "transformer" outdoor transformer tank       (print 3)
//        "tower"       lattice take-off tower         (print 1)
//        "chimney"     brick chimney                  (print 1)
//        "annex"       control room, solid             (print 1)
//        "feeder"      trolley feeder frame on its roof (print 1)
//        "mgset"       motor-generator set, interior  (print 2 or 3)
//        "site"        scenery only: hillside pad and curved grade (not a kit part)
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
SHOW_INTERIOR = false;  // motor-generator sets in the "all" view
SHOW_TOWER    = false;  // lattice take-off tower (not seen in the 1976 photos; poles only)
SHOW_SITE     = false;  // hillside pad and curved grade in the "all" view
PAINT = "";

COL_BRICK = "#9A5A44";   // estimate: red-tan common brick (1976 photos)
COL_STONE = "#B9B2A3";   // concrete coping, sills, lintels
COL_FOUND = "#A8A398";
COL_SASH  = "#3B3D3C";
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_DOOR  = "#5B4128";
COL_ROOF  = "#4A4744";   // tar and gravel
COL_STEEL = "#5E6266";
COL_INSUL = "#7A4E32";   // brown glazed porcelain
COL_TANK  = "#6B7068";
COL_MACH  = "#3E4A3F";
PAINTS = [["brick", COL_BRICK], ["stone", COL_STONE], ["foundation", COL_FOUND], ["sash", COL_SASH],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["roof", COL_ROOF], ["steel", COL_STEEL],
          ["insulator", COL_INSUL], ["tank", COL_TANK], ["machine", COL_MACH]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }

function ft(v) = v * 304.8 / SCALE;
T  = SCALE >= 80 ? 1.6 : SCALE >= 40 ? 2.4 : 3.2;     // printed wall thickness, mm
SASH_T = max(ft(0.12), 0.5);                          // sash depth, mm
BAR    = max(ft(0.17), 0.45);                         // muntin width, mm

// ---------------- building (feet) ----------------
// Doris plan read from the 1976 photos (estimate): an offset T / L. The tall high-tension
// room (50 ft along the track x 84 ft deep) stands at the railroad-west end, its 84 ft side
// running away from the track. The lower motor-generator wing (60 x 40 ft) runs east from it,
// flush with the track-side wall. A one-storey control room with the trolley feeder frame
// projects from the wing's track side near its east end.
HT_L = 50; HT_W = 84; HT_H = 44;               // high-tension room (50 x 84 known; height estimate)
MG_X0 = HT_L; MG_L = 60; MG_W = 40; MG_H = 32;  // motor-generator wing (60 x 40 known; height estimate)
MG_Y0 = HT_W - MG_W;                            // wing flush with the track side
CR_X0 = MG_X0 + 42; CR_L = 16; CR_D = 12; CR_H = 15;   // control room annex (all estimate)
PARAPET = 2.5;                             // roof surface below top of coping
FND  = 2.0;                                // concrete foundation showing above grade
PP = 0.4; PW = 2.0;                        // shallow pier framing the recessed panels
WT_H = 1.0; WT_P = PP + 0.15;              // brick water table
BELT_P = 0.3;                              // belt course proud
CORN_H = 1.5; CORN_P = PP + 0.1;           // corbelled band under the coping
COP_H = 0.75; COP_P = PP + 0.3;            // concrete coping

// window rows [w, sill, h]
LO_HT = [8, 3, 14];    UP_HT = [6, 34, 6];    BELT_HT = 29;
LO_MG = [7, 4, 11];    UP_MG = [7, 21, 4.5];  BELT_MG = 18;
PAIR  = [3, 36, 5];    // paired small windows high in the HT east face
CLR   = [5, MG_H + 2, 4];  // clerestory over the wing roof

function bays(L, n) = [for (i = [0 : n]) [i * L / n, 0]];
function bayc(L, n, i) = (i + 0.5) * L / n;
function win(u, s) = [u, 0, s[0], s[1], s[2]];
function two(L, n) = [for (i = [0 : n - 1]) each [win(bayc(L, n, i), LO_HT), win(bayc(L, n, i), UP_HT)]];
function twomg(L, n, skip = -1) = [for (i = [0 : n - 1]) if (i != skip) each [win(bayc(L, n, i), LO_MG), win(bayc(L, n, i), UP_MG)]];

// wall: [name, n, ox, oy, L, H, trimStart, trimEnd, ext, piers[[u,z0]], watertable[[a,b]], belt_z, belt[[a,b]], openings]
//   n: outward normal 0 = -y (back, away from track), 1 = +x (east), 2 = +y (track), 3 = -x (west)
//   openings [u, type, w, sill, h]  type 0 window, 1 big wood doors, 2 personnel door
WALLS = [
  ["HT back", 0, 0, 0, HT_L, HT_H, 0, 0, 1, bays(HT_L, 3), [[0, HT_L]], BELT_HT, [[0, HT_L]], two(HT_L, 3)],
  ["HT west end", 3, 0, 0, HT_W, HT_H, 1, 1, 0, bays(HT_W, 6), [[0, HT_W]], BELT_HT, [[0, HT_W]], two(HT_W, 6)],
  ["HT track end", 2, 0, HT_W, HT_L, HT_H, 0, 0, 1, bays(HT_L, 3), [[0, HT_L]], BELT_HT, [[0, HT_L]],
      [win(bayc(HT_L, 3, 0), LO_HT), [HT_L / 2, 1, 10, 0, 14], win(bayc(HT_L, 3, 2), LO_HT),
       for (i = [0 : 2]) win(bayc(HT_L, 3, i), UP_HT)]],
  ["HT east side", 1, HT_L, 0, HT_W, HT_H, 1, 1, 0,
      [[0, 0], [HT_W, 0], [MG_Y0 / 2 - 11, 0], [MG_Y0 / 2 + 11, 0], [MG_Y0 + MG_W / 2, MG_H]],
      [[0, MG_Y0 - WT_P - 0.1]], BELT_HT, [[0, MG_Y0 - WT_P - 0.1]],
      [win(MG_Y0 / 2, LO_HT), win(MG_Y0 / 2 - 3, PAIR), win(MG_Y0 / 2 + 3, PAIR),
       for (i = [0 : 2]) win(MG_Y0 + 8 + 12 * i, CLR)]],
  ["MG back side", 0, MG_X0, MG_Y0, MG_L, MG_H, 0, 0, 1, bays(MG_L, 4), [[0, MG_L]], BELT_MG, [[0, MG_L]], twomg(MG_L, 4)],
  ["MG east end", 1, MG_X0 + MG_L, MG_Y0, MG_W, MG_H, 1, 1, 0, [[0, 0], [MG_W, 0], [27, 0]], [[0, MG_W]], BELT_MG, [[0, MG_W]],
      [[13, 1, 10, 0, 14], win(13, UP_MG), win(33.5, [7, 4, 12]), win(33.5, UP_MG)]],
  ["MG track side", 2, MG_X0, HT_W, MG_L, MG_H, 0, 0, 1, bays(MG_L, 4), [[0, MG_L]], BELT_MG, [[0, MG_L]],
      [each twomg(MG_L, 4, 3), win(bayc(MG_L, 4, 3), UP_MG)]]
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
ROOFS = [[T, ft(HT_L) - 2 * T, T, ft(HT_W) - 2 * T, HT_H], [ft(MG_X0), ft(MG_L) - T, ft(MG_Y0) + T, ft(MG_W) - 2 * T, MG_H]];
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
module roof_hatch() paint("roof") fbox(36, 60, HT_H - PARAPET, 4, 4, 2.5);
module fbox(x, y, z, l, w, h) translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]);

// ---------------- control room annex (print solid, one piece) ----------------
module annex() {   // local frame: x along the wing, y out toward the track, z up; feet
    paint("foundation") fbox(0, 0, 0, CR_L, CR_D, FND);
    paint("brick") difference() {
        fbox(0, 0, FND, CR_L, CR_D, CR_H - FND - COP_H);
        fbox(CR_L / 2 - 3.5, CR_D - 0.5, 3.5, 7, 1, 7);        // track-side window
        fbox(CR_L - 0.5, 4, FND, 1, 3.5, 7.5);                 // east door
    }
    paint("brick") for (k = [0 : 2]) fbox(-0.2 + k * 0.1, -0.2 + k * 0.1, CR_H - COP_H - CORN_H + k * 0.5, CR_L + 0.4 - k * 0.2, CR_D + 0.4 - k * 0.2, 0.5);
    paint("stone") fbox(-0.3, 0, CR_H - COP_H, CR_L + 0.6, CR_D + 0.3, COP_H);
    paint("roof") fbox(0.5, 0, CR_H - PARAPET, CR_L - 1, CR_D - 0.5, PARAPET - COP_H);
    paint("stone") fbox(CR_L / 2 - 3, CR_D, 11.2, 6, 0.25, 1.4);       // name tablet over the window
    paint("stone") fbox(CR_L / 2 - 3.9, CR_D, 3.0, 7.8, 0.4, 0.5);     // sill
    paint("stone") fbox(CR_L / 2 - 3.8, CR_D, 10.5, 7.6, 0.3, 0.7);    // lintel
    paint("glass") fbox(CR_L / 2 - 3.5, CR_D - 0.6, 3.5, 7, 0.1, 7);
    paint("doors") fbox(CR_L - 0.6, 4, FND, 0.2, 3.5, 7.5);
}
// trolley feeder frame on the control room roof: steel H frame, insulators, toward the track
module feeder() {
    S = 0.5;
    paint("steel") {
        for (x = [1, 14]) { fbox(x, 1, 0, S, S, 5); fbox(x, 1, 4.5, S, 12, S); }   // posts and outriggers
        fbox(0, 12.5, 4.5, 15.5, S, S); fbox(0, 7, 4.5, 15.5, S, S);             // cross members
        for (x = [1, 14]) stick([ft(x + S / 2), ft(1.25), ft(1)], [ft(x + S / 2), ft(9), ft(4.5)], S * 0.7);
        fbox(0.5, 0.5, -0.3, 14.5, 2, 0.3);                                       // base plate (glue to roof)
    }
    for (x = [2.5, 5.5, 8.5, 11.5], y = [7, 12.5]) translate([ft(x), ft(y + S / 2), ft(4.5 + S)]) insulator(1.6, 0.45);
}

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
module mgset() paint("machine") {   // synchronous motor between two 1,000 kW generators, on a bed (estimate)
    fbox(-2, -15, 0, 12, 30, 1.5);
    translate([ft(4), 0, ft(6)]) rotate([90, 0, 0]) {
        cylinder(r = ft(4.5), h = ft(6), center = true, $fn = 40);
        for (s = [-1, 1]) translate([0, 0, s * ft(8)]) cylinder(r = ft(3.8), h = ft(6), center = true, $fn = 40);
        cylinder(r = ft(0.7), h = ft(28), center = true, $fn = 16);
    }
    for (y = [-11, -3, 5]) fbox(1, y, 1.5, 6, 6, 3);   // pedestals
}


// ---------------- site (scenery, estimate) ----------------
// Google Earth 2024: the slab lies SW of the grade (now the Palouse to Cascades Trail), two
// bungalow pads NW of it along the grade, a row of trees on the far side. Siding and main
// pass the track side; the curve here is gentle.
SITE_R = 1146;          // track radius, ft (5 degree curve, estimate)
SIDING_Y = HT_W + 40;   // siding centre line, ft (estimate)
MAIN_Y   = HT_W + 54;   // main track centre line, ft (estimate)
module site() {
    paint("foundation") fbox(-40, -40, -1.2, HT_L + MG_L + 80, HT_W + 90, 0.8);   // graded pad
    cx = (HT_L + MG_L) / 2;
    for (yy = [SIDING_Y, MAIN_Y]) let(r = SITE_R - (MAIN_Y - yy), cy = MAIN_Y - SITE_R)
        paint("stone") translate([ft(cx), ft(cy), -ft(0.4)])
            rotate([0, 0, 90 - 7]) rotate_extrude(angle = 14, $fn = 360)
                translate([ft(r - 6), 0]) square([ft(12), ft(1.2)]);
}

// ---------------- assembled ----------------
module assembled() {
    for (W = WALLS) multmatrix(wm(W)) wall_local(W, true);
    for (R = ROOFS) roof_slab(R);
    roof_hatch();
    translate([ft(CR_X0), ft(HT_W), 0]) { annex(); translate([0, 0, ft(CR_H - PARAPET)]) feeder(); }
    translate([ft(14), ft(8), ft(HT_H - PARAPET)]) roofsteel();
    for (i = [0 : 5]) translate([ft(12 + (i % 3) * 6), ft(34 + floor(i / 3) * 6), ft(HT_H - PARAPET)]) arrester();
    translate([ft(44), ft(78), ft(HT_H - PARAPET)]) chimney();
    if (SHOW_YARD) {
        for (i = [0 : 2]) translate([ft(HT_L + 14 + 12 * i), ft(MG_Y0 - 14), 0]) transformer();
        if (SHOW_TOWER) translate([-ft(26), ft(14), 0]) tower();
        paint("foundation") fbox(HT_L + 4, MG_Y0 - 24, -0.4, 44, 20, 0.4);   // transformer yard slab (estimate)
    }
    if (SHOW_SITE) site();
    if (SHOW_INTERIOR) for (i = [0 : 2]) translate([ft(MG_X0 + 12 + 18 * i), ft(MG_Y0 + MG_W / 2), ft(FND)]) mgset();
}

// ---------------- parts list ----------------
module list_parts() {
    echo(str("Doris Substation (No. 22) kit, SCALE 1:", SCALE, ", BED ", BED, " mm, wall ", T, " mm"));
    for (i = [0 : len(WALLS) - 1]) let(W = WALLS[i], c = cuts(W))
        echo(str("WALL ", i, " ", W[0], ": ", len(c) - 1, " piece(s) x ", nrows(W), " row(s), ",
                 round(ft(W[4])), " x ", round(ft(W[5])), " mm, cuts at ", c, " ft"));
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
else if (PART == "site") site();
else if (PART == "annex") annex();
else if (PART == "feeder") feeder();
else if (PART == "list") list_parts();
