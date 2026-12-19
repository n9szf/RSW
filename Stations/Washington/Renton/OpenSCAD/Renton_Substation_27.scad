// =====================================================================
//  MILWAUKEE ROAD - RENTON, WASH. SUBSTATION No. 27 (1920)
//  Coast Division electrification, Seattle line: 100 kV AC in from the
//  transmission line, stepped down to 2,300 V in the transformer (high-
//  tension) room, motor-generator sets giving 3,000 V DC to the trolley.
//  Rooftop electric billboard "THE OLYMPIAN - BEST to the EAST" and
//  "THE MILWAUKEE ROAD" in lit letters on the front frieze, facing the line.
//  The building SURVIVES at 450 Shattuck Ave S, Renton (offices since 1978,
//  additions 2007 and 2015; "Substation No. 27" still on the south wall).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE KIT for review.
//
//  KNOWN
//   - No. 27, built 1920, 450 Shattuck Ave S; offices from 1978 (caption of
//     the then-and-now set by etuaz on Flickr, photos courtesy Puget Sound
//     Regional Archives and Renton Historical Society).
//   - Journal of Electricity, 1 Apr 1919: the Coast substations are brick,
//     tar-and-gravel flat roofs, "T-shaped with a 50 by 84 foot high-tension
//     room in the rear and a 40 by 60 foot room in front for the motor
//     generator set".
//   - King County assessor photo (c.1938-63, "Renton (Annex) ... 440
//     Shattuck"): low front room toward the track with three pilastered
//     bays, steel sash, corbelled panel heads, lit-letter frieze and the
//     billboard on a steel frame with six gooseneck lamps; tall rear room
//     with a belt course high up, paired upper windows in the end walls,
//     roof bushings and small arrester frames on its roof; a lattice line
//     tower at the end of the rear room.
//   - 1963 assessor photo from Shattuck Ave: lattice tower against the west
//     end of the tall room, front room lower, to its right (track side).
//   - Google Earth 2024: the original T is the middle of today's complex;
//     front room roof about 64 x 45 ft over the parapets, track to the SE.
//   - 1978 and 1987 photos: pilasters, belt course, arched lower window in
//     the end wall (may be a 1978 change), brick colour.
//  ESTIMATE (check - TDQ)
//   - All heights (rear room 44 ft, front room 30 ft to the coping, from
//     the photo proportions), window and door sizes, counts and places,
//     a second lattice tower at the east end (seen in the assessor photo,
//     place estimated), the billboard size (40 x 13 ft), the frieze and
//     lettering size, the place of the "SUBSTATION No. 27" tablet, the
//     roof steel, the brick colour (2026 photo red-brown; 1978/1987 prints
//     look buff - faded prints or later paint?).
//   - The front room is drawn centred on the rear room (satellite).
//
//  Stand-alone kit file (no includes, no BOSL2). Fonts: Liberation Sans
//  (ships with OpenSCAD).
//  x along the rear room, y = 0 north (town) side, +y toward the track
//  (south-east). Seen from the track x runs right to left: x = 0 is the
//  EAST end, x = 84 ft the WEST (Shattuck Ave) end.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART  "all"        assembled model in colour (PAINT = "" or one paint)
//        "wall"       print piece WALL (0-6), PIECE, ROW - flat, face up
//        "roof"       roof slab ROOM 0 rear / 1 front, PIECE
//        "billboard"  sign board with raised letters, flat face up (print 1)
//        "signframe"  billboard legs, back braces and lamps      (print 1)
//        "roofsteel"  rooftop bushing frame                     (print 1)
//        "arrester"   lightning arrester                        (print 6)
//        "tower"      lattice line tower                        (print 2)
//        "mgset"      motor-generator set, interior             (print 2)
//        "list"       echo the list of print pieces for this SCALE/BED
// =====================================================================
SCALE = 87;
PART  = "all";
WALL  = 0;
PIECE = 0;
ROW   = 0;
ROOM  = 0;
HALF  = 0;          // billboard: 0 whole, 1 left half, 2 right half (O and G: the board is longer than BED)
BED   = 250;        // longest piece your printer takes, mm
SHOW_YARD     = true;   // the two lattice line towers in the "all" view
SHOW_SIGN     = true;   // rooftop billboard in the "all" view
SHOW_INTERIOR = false;  // motor-generator sets in the "all" view
PAINT = "";

COL_BRICK  = "#7E3F2E";   // estimate: dark red-brown brick (2026 photo, colourised 1920s print)
COL_STONE  = "#B9B2A3";   // concrete coping, sills, lintels, tablet
COL_FOUND  = "#A8A398";
COL_SASH   = "#3B3D3C";
COL_GLASS  = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_DOOR   = "#5B4128";
COL_ROOF   = "#4A4744";   // tar and gravel
COL_STEEL  = "#4E5256";
COL_INSUL  = "#7A4E32";   // brown glazed porcelain
COL_MACH   = "#3E4A3F";
COL_BOARD  = "#2F3B3A";   // billboard face, dark (photo)
COL_LETTER = "#EDE6C8";   // billboard letters, white
COL_GOLD   = "#D2B04A";   // frieze letters, yellow (colourised photo)
PAINTS = [["brick", COL_BRICK], ["stone", COL_STONE], ["foundation", COL_FOUND], ["sash", COL_SASH],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["roof", COL_ROOF], ["steel", COL_STEEL],
          ["insulator", COL_INSUL], ["machine", COL_MACH], ["board", COL_BOARD],
          ["letters", COL_LETTER], ["gold", COL_GOLD]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }

function ft(v) = v * 304.8 / SCALE;
T  = SCALE >= 80 ? 1.6 : SCALE >= 40 ? 2.4 : 3.2;     // printed wall thickness, mm
SASH_T = max(ft(0.12), 0.5);                          // sash depth, mm
BAR    = max(ft(0.17), 0.45);                         // muntin width, mm
FONT   = "Liberation Sans:style=Bold";

// ---------------- building (feet) ----------------
HT_L = 84; HT_W = 50; HT_H = 44;               // rear high-tension room (84 x 50 known; height estimate)
MG_X0 = 12; MG_L = 60; MG_W = 40; MG_H = 30;   // front motor-generator room (60 x 40 known; height estimate)
PARAPET = 3.0;                             // roof surface below top of coping
FND  = 2.0;                                // concrete foundation showing above grade
PP = 0.67; PW = 2.0;                       // pilaster: proud, width
WT_H = 1.0; WT_P = PP + 0.15;              // brick water table
BELT_P = 0.35;                             // belt course proud
CORN_H = 1.5; CORN_P = PP + 0.1;           // corbelled cornice under the coping
COP_H = 0.75; COP_P = PP + 0.3;            // concrete coping
FRIEZE = [23.2, 27.5];                     // front-room lettered frieze band (estimate)

// window rows [w, sill, h]
LO_HT = [6, 4, 17];    UP_HT = [5, 33, 7.5];  BELT_HT = 30.5;
LO_MG = [8, 3, 9.5];   UP_MG = [8, 14.2, 7.6]; BELT_MG = 13.2;
CLR   = [5, 33, 6.5];  // clerestory over the front-room roof

function bays(L, n) = [for (i = [0 : n]) [i * L / n, 0]];
function bayc(L, n, i) = (i + 0.5) * L / n;
function win(u, s) = [u, 0, s[0], s[1], s[2]];
function two(L, n) = [for (i = [0 : n - 1]) each [win(bayc(L, n, i), LO_HT), win(bayc(L, n, i), UP_HT)]];
function twomg(L, n, skip = -1) = [for (i = [0 : n - 1]) if (i != skip) each [win(bayc(L, n, i), LO_MG), win(bayc(L, n, i), UP_MG)]];
// end walls: corner piers plus two piers either side of a 16 ft centre bay
ENDP = [[0, 0], [17, 0], [33, 0], [50, 0]];
function endwin(lower) = [[23, 0, UP_HT[0], UP_HT[1], UP_HT[2]], [27, 0, UP_HT[0], UP_HT[1], UP_HT[2]], each lower];

// wall: [name, n, ox, oy, L, H, trimStart, trimEnd, ext, piers[[u,z0]], watertable[[a,b]], belt_z, belt[[a,b]],
//        openings, texts, frieze]
//   n: outward normal 0 = -y (north/town), 1 = +x (east), 2 = +y (track), 3 = -x (west)
//   openings [u, type, w, sill, h]  type 0 window, 1 big wood doors, 2 personnel door
//   texts [[string, u, v, size_ft, paint]]  raised letters, centred at (u, v)
//   frieze true = lettered band under the cornice (front room)
WALLS = [
  ["Rear room north side", 0, 0, 0, HT_L, HT_H, 0, 0, 1, bays(HT_L, 7), [[0, HT_L]], BELT_HT, [[0, HT_L]], two(HT_L, 7), [], false],
  ["Rear room east end", 3, 0, 0, HT_W, HT_H, 1, 1, 0, ENDP, [[0, HT_W]], BELT_HT, [[0, HT_W]],
      endwin([win(25, LO_HT)]), [], false],
  ["Rear room west end (big doors, line tower)", 1, HT_L, 0, HT_W, HT_H, 1, 1, 0, ENDP, [[0, HT_W]], BELT_HT, [[0, HT_W]],
      endwin([[25, 1, 10, 0, 14], win(8.5, LO_HT), win(41.5, LO_HT)]), [], false],
  ["Rear room track side (clerestory, tablet)", 2, 0, HT_W, HT_L, HT_H, 0, 0, 1,
      [[0, 0], [HT_L, 0], for (u = [MG_X0 : 12 : MG_X0 + MG_L]) [u, MG_H]],
      [[0, MG_X0 - WT_P - 0.1], [MG_X0 + MG_L + WT_P + 0.1, HT_L]], BELT_HT,
      [[0, MG_X0 - WT_P - 0.1], [MG_X0 + MG_L + WT_P + 0.1, HT_L]],
      [win(MG_X0 / 2, LO_HT), win(MG_X0 / 2, UP_HT), win(HT_L - MG_X0 / 2, LO_HT), win(HT_L - MG_X0 / 2, UP_HT),
       for (i = [0, 1, 3, 4]) win(MG_X0 + 6 + 12 * i, CLR)],
      [["SUBSTATION No. 27", HT_L / 2, 36.2, 1.6, "stone"]], false],
  ["Front room east side", 3, MG_X0, HT_W, MG_W, MG_H, 0, 1, 0, bays(MG_W, 2), [[0, MG_W]], BELT_MG, [[0, MG_W]],
      twomg(MG_W, 2), [], true],
  ["Front room west side (door)", 1, MG_X0 + MG_L, HT_W, MG_W, MG_H, 0, 1, 0, bays(MG_W, 2), [[0, MG_W]], BELT_MG, [[0, MG_W]],
      [win(bayc(MG_W, 2, 0), LO_MG), win(bayc(MG_W, 2, 0), UP_MG), [bayc(MG_W, 2, 1), 2, 4, 0, 8.5], win(bayc(MG_W, 2, 1), UP_MG)],
      [], true],
  ["Front room track face (lettered frieze)", 2, MG_X0, HT_W + MG_W, MG_L, MG_H, 0, 0, 1, bays(MG_L, 3), [[0, MG_L]], BELT_MG, [[0, MG_L]],
      twomg(MG_L, 3), [["THE MILWAUKEE ROAD", MG_L / 2, (FRIEZE[0] + FRIEZE[1]) / 2 + 0.2, 3.0, "gold"]], true]
];
function texts(W) = W[14];
function mir(W) = W[1] == 2 || W[1] == 3;     // wall frames that are mirror images seen from outside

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
            ubox(a, b, z0, W[15] ? FRIEZE[0] : Hf - COP_H, PP);
        }
        for (r = W[10]) ubox(r[0], r[1], FND, FND + WT_H, WT_P, ee(r[0], WT_P), ee(r[1], WT_P));
        for (r = W[12]) ubox(r[0], r[1], W[11], W[11] + 0.6, PP + BELT_P, ee(r[0], PP + BELT_P), ee(r[1], PP + BELT_P));
        // corbelled panel heads: three stepped courses under the belt / frieze between the piers
        for (k = [0 : 2]) ubox(0, Lf, (W[15] ? FRIEZE[0] : W[11]) - 1.2 + k * 0.4, (W[15] ? FRIEZE[0] : W[11]), 0.15 + k * 0.17);
        if (W[15]) {   // lettered frieze: flush band at pier face, moulded belt under it
            ubox(0, Lf, FRIEZE[0], Hf - COP_H, PP, ee(0, PP), ee(Lf, PP));
            ubox(0, Lf, FRIEZE[0] - 0.1, FRIEZE[0] + 0.5, PP + BELT_P, ee(0, PP + BELT_P), ee(Lf, PP + BELT_P));
        }
        for (k = [0 : 2]) ubox(0, Lf, Hf - COP_H - CORN_H + k * 0.5, Hf - COP_H, PP - 0.2 + k * 0.15,
                               ee(0, PP - 0.2 + k * 0.15), ee(Lf, PP - 0.2 + k * 0.15));
    }
    // concrete coping on the parapet: full wall thickness plus the overhang
    paint("stone") translate([0, 0, -T]) ubox(0, Lf, Hf - COP_H, Hf, 0, ee(0, COP_P), ee(Lf, COP_P));
    paint("stone") ubox(0, Lf, Hf - COP_H, Hf, COP_P, ee(0, COP_P), ee(Lf, COP_P));
}
module wall_text(W) for (t = texts(W)) {
    s = t[3]; base = W[15] ? PP : PP; h = max(ft(0.25), 0.4);
    // tablet behind the inscription
    if (t[4] == "stone") paint("stone")
        translate([ft(t[1] - (len(t[0]) * s * 0.72 + 2) / 2), ft(t[2] - s * 0.5 - 0.8), 0])
            cube([ft(len(t[0]) * s * 0.72 + 2), ft(s + 1.6), ft(PP + 0.12)]);
    lift = t[4] == "stone" ? PP + 0.12 : base;
    paint(t[4] == "stone" ? "stone" : t[4])
        translate([ft(t[1]), ft(t[2]), ft(lift) - 0.01])
            mirror([mir(W) ? 1 : 0, 0, 0]) linear_extrude(h + 0.01)
                text(t[0], size = ft(s), font = FONT, halign = "center", valign = "center", spacing = 1.05);
}
module wall_coping_core(W) paint("stone") {
    ts = W[6] * T; te = W[7] * T;
    translate([ts, ft(W[5] - COP_H), -T]) cube([ft(W[4]) - ts - te, ft(COP_H), T]);
}
module opening_cut(o) translate([ft(o[0] - o[2] / 2), ft(o[3]), -T - 1]) cube([ft(o[2]), ft(o[4]), ft(3) + T + 2]);
module sash(o, glass) {
    w = ft(o[2]); h = ft(o[4]);
    cols = max(2, round(o[2] / 1.4)); rows = max(2, round(o[4] / 1.3));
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
        for (o = ops) opening_cut(o);
    }
    wall_text(W);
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
// The printed piece is always the wall as seen from OUTSIDE (letters read the right way):
// walls whose frame is a mirror image (track side, west side) are mirrored back here.
module wall_piece(W, piece, row) {
    c = cuts(W); n = len(c) - 1; r = nrows(W);
    a = ft(c[piece]) - (piece == 0 ? ft(3) : 0);
    b = ft(c[piece + 1]) + (piece == n - 1 ? ft(3) : 0);
    v0 = row == 0 ? -1 : ft(W[5]) * row / r; v1 = row == r - 1 ? ft(W[5]) + 1 : ft(W[5]) * (row + 1) / r;
    translate([mir(W) ? b - a : 0, 0, 0]) mirror([mir(W) ? 1 : 0, 0, 0])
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
module fbox(x, y, z, l, w, h) translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]);
module roof_hatch() paint("roof") fbox(70, 36, HT_H - PARAPET, 4, 4, 2.5);

// ---------------- details ----------------
module insulator(h = 3, r = 0.6) paint("insulator") {
    cylinder(r = ft(r * 0.45), h = ft(h), $fn = 10);
    for (z = [0.4 : 0.6 : h - 0.2]) translate([0, 0, ft(z)]) cylinder(r1 = ft(r), r2 = ft(r * 0.5), h = ft(0.3), $fn = 14);
}
module stick(a, b, s = 0.5) hull() { translate(a) cube(ft(s), center = true); translate(b) cube(ft(s), center = true); }
module roofsteel() {   // bushing frame on the rear roof, 14 ft tall, 20 x 10 ft: 100 kV in (estimate)
    S = max(0.5, 1.6 * 87 / SCALE / 3.48);
    paint("steel") for (x = [0, 20], y = [0, 10]) fbox(x, y, 0, S, S, 14);
    paint("steel") for (y = [0, 10]) { fbox(-1, y, 13, 22 + S, S, S); fbox(-1, y, 8, 22 + S, S, S); }
    paint("steel") for (x = [0, 20]) fbox(x, 0, 13, S, 10 + S, S);
    for (y = [0, 10], i = [0 : 2]) translate([ft(2 + 8 * i), ft(y + S / 2), ft(13 + S)]) insulator(3);
    paint("steel") fbox(-1, -1, -0.3, 23, 12.5, 0.3);   // base plate (glue to roof)
}
module arrester() {   // lightning arrester on a small frame (photo shows small frames with insulators)
    paint("steel") { cylinder(r = ft(1.4), h = ft(4), $fn = 24); translate([0, 0, ft(4)]) cylinder(r1 = ft(1.4), r2 = ft(1.0), h = ft(0.6), $fn = 24); }
    translate([0, 0, ft(4.6)]) insulator(3, 0.7);
}
module tower(H = 52, Lx = 8, Ly = 14) {   // lattice line tower, square-ish, taller than the building (estimate)
    S = 0.6;
    paint("steel") {
        for (x = [0, Lx], y = [0, Ly]) fbox(x, y, 0, S, S, H);
        for (z = [0 : 8 : H - 8]) {
            for (y = [0, Ly]) { stick([ft(0), ft(y), ft(z)], [ft(Lx), ft(y), ft(z + 8)], S * 0.6); stick([ft(Lx), ft(y), ft(z)], [ft(0), ft(y), ft(z + 8)], S * 0.6); }
            for (x = [0, Lx]) { stick([ft(x), ft(0), ft(z)], [ft(x), ft(Ly), ft(z + 8)], S * 0.6); stick([ft(x), ft(Ly), ft(z)], [ft(x), ft(0), ft(z + 8)], S * 0.6); }
            fbox(0, 0, z + 8, Lx + S, S, S); fbox(0, Ly, z + 8, Lx + S, S, S);
        }
        fbox(0, -6, H - 2, S, Ly + 12, S); fbox(Lx, -6, H - 2, S, Ly + 12, S);   // cross arms across the line
        fbox(0, -6, H - 2, Lx + S, S, S);  fbox(0, Ly + 6, H - 2, Lx + S, S, S);
        fbox(0, 0, H, Lx + S, S, S); fbox(0, Ly, H, Lx + S, S, S);               // top frame
    }
    for (y = [-5, Ly / 2, Ly + 5]) translate([ft(Lx / 2), ft(y), ft(H - 2 - 4)]) insulator(4, 0.7);
    paint("foundation") for (x = [0, Lx], y = [0, Ly]) fbox(x - 1, y - 1, -0.5, 2.6, 2.6, 1.5);
}
module mgset() paint("machine") {   // synchronous motor between two 1,000 kW generators, on a bed (estimate)
    fbox(-2, -15, 0, 12, 30, 1.5);
    translate([ft(4), 0, ft(6)]) rotate([90, 0, 0]) {
        cylinder(r = ft(4.5), h = ft(6), center = true, $fn = 40);
        for (s = [-1, 1]) translate([0, 0, s * ft(8)]) cylinder(r = ft(3.8), h = ft(6), center = true, $fn = 40);
        cylinder(r = ft(0.7), h = ft(28), center = true, $fn = 16);
    }
    for (y = [-11, -3, 5]) fbox(1, y, 1.5, 6, 6, 3);   // pedestals
}

// ---------------- rooftop billboard (estimate from the assessor photo) ----------------
SB_L = 40; SB_H = 13; SB_T = 0.6; SB_UP = 3;    // board, feet; bottom 3 ft over the roof
// board printed flat, face up, letters raised
module billboard() {
    paint("board") difference() {
        cube([ft(SB_L), ft(SB_H), ft(SB_T)]);
    }
    paint("board") for (r = [[0, 0, SB_L, 0.6], [0, SB_H - 0.6, SB_L, 0.6], [0, 0, 0.6, SB_H], [SB_L - 0.6, 0, 0.6, SB_H]])
        translate([ft(r[0]), ft(r[1]), ft(SB_T)]) cube([ft(r[2]), ft(r[3]), max(ft(0.2), 0.3)]);   // frame moulding
    h = max(ft(0.2), 0.4);
    paint("letters") translate([ft(SB_L / 2), ft(SB_H * 0.71), ft(SB_T) - 0.01]) linear_extrude(h + 0.01)
        resize([ft(SB_L - 3.5), 0], auto = [false, true])
            text("THE OLYMPIAN", size = ft(4.2), font = FONT, halign = "center", valign = "center", spacing = 1.04);
    paint("letters") translate([ft(SB_L / 2), ft(SB_H * 0.27), ft(SB_T) - 0.01]) linear_extrude(h + 0.01)
        resize([ft(SB_L - 4), 0], auto = [false, true])
            text("BEST to the EAST", size = ft(3.6), font = FONT, halign = "center", valign = "center");
}
// legs, back braces and six gooseneck lamps; board front face at y = 0, facing +y (the track)
module signframe() paint("steel") {
    S = max(0.45, ft(0.5)) / ft(1);
    for (x = [1, SB_L / 2 - 0.3, SB_L - 1.6]) {
        fbox(x, -SB_T - 0.5, 0, S, S, SB_UP + SB_H);                 // post behind the board
        stick([ft(x + S / 2), ft(-SB_T - 7), ft(0.2)], [ft(x + S / 2), ft(-SB_T - 0.5), ft(SB_UP + SB_H * 0.8)], S);   // raking strut
        fbox(x - 0.3, -SB_T - 7.5, 0, S + 0.6, 7.5, 0.3);            // foot plate on the roof
    }
    fbox(0, -SB_T - 0.5, SB_UP + 0.5, SB_L, S, S);                    // rails
    fbox(0, -SB_T - 0.5, SB_UP + SB_H - 1, SB_L, S, S);
    for (i = [0 : 5]) let(x = 3 + i * (SB_L - 6) / 5) {               // goosenecks over the top edge
        fbox(x, -SB_T - 0.5, SB_UP + SB_H - 1, S, S, 2.4);
        fbox(x, -SB_T - 0.5, SB_UP + SB_H + 1.2, S, 4.2 + SB_T, S);
        translate([ft(x + S / 2), ft(3.4), ft(SB_UP + SB_H + 0.6)]) cylinder(r1 = ft(0.7), r2 = ft(0.25), h = ft(0.8), $fn = 16);
    }
}
module billboard_placed() {
    translate([ft(MG_X0 + MG_L / 2 + SB_L / 2), ft(HT_W + MG_W - 5), ft(MG_H - PARAPET)]) {
        // board frame -> world: x' = -x, y' = z, z' = y (face toward +y, letters read from the track)
        translate([0, 0, ft(SB_UP)]) multmatrix([[-1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) translate([0, 0, -ft(SB_T)]) billboard();
        translate([-ft(SB_L), 0, 0]) signframe();
    }
}

// ---------------- assembled ----------------
module assembled() {
    for (W = WALLS) multmatrix(wm(W)) wall_local(W, true);
    for (R = ROOFS) roof_slab(R);
    roof_hatch();
    translate([ft(8), ft(8), ft(HT_H - PARAPET)]) roofsteel();
    translate([ft(56), ft(8), ft(HT_H - PARAPET)]) roofsteel();
    for (i = [0 : 5]) translate([ft(34 + (i % 3) * 6), ft(14 + floor(i / 3) * 8), ft(HT_H - PARAPET)]) arrester();
    if (SHOW_SIGN) billboard_placed();
    if (SHOW_YARD) {
        translate([ft(HT_L + 1), ft(HT_W / 2 - 7), 0]) tower();         // west end, against the wall (1963 photo)
        translate([-ft(8 + 6), ft(HT_W / 2 - 7), 0]) tower();           // east end (assessor photo; place estimate)
    }
    if (SHOW_INTERIOR) for (i = [0 : 1]) translate([ft(MG_X0 + 15 + 22 * i), ft(HT_W + MG_W / 2), ft(FND)]) mgset();
}

// ---------------- parts list ----------------
module list_parts() {
    echo(str("Renton Substation No. 27 kit, SCALE 1:", SCALE, ", BED ", BED, " mm, wall ", T, " mm"));
    for (i = [0 : len(WALLS) - 1]) let(W = WALLS[i], c = cuts(W))
        echo(str("WALL ", i, " ", W[0], ": ", len(c) - 1, " piece(s) x ", nrows(W), " row(s), ",
                 round(ft(W[4])), " x ", round(ft(W[5])), " mm, cuts at ", c, " ft"));
    for (k = [0 : 1]) echo(str("ROOF ", k, ": ", rgrid(ROOFS[k])[0] * rgrid(ROOFS[k])[1], " piece(s), ",
                               round(ROOFS[k][1]), " x ", round(ROOFS[k][3]), " mm"));
    echo(str("BILLBOARD: ", round(ft(SB_L)), " x ", round(ft(SB_H)), " mm", ft(SB_L) > BED ? " - longer than BED: print HALF=1 and HALF=2 and butt-join behind a styrene strip" : ""));
}

if (PART == "all") assembled();
else if (PART == "wall") wall_piece(WALLS[WALL], PIECE, ROW);
else if (PART == "roof") roof_piece(ROOM, PIECE);
else if (PART == "billboard") {
    if (HALF == 0) billboard();
    else translate([HALF == 2 ? -ft(SB_L / 2) : 0, 0, 0]) intersection() {
        billboard(); translate([HALF == 2 ? ft(SB_L / 2) : -1, -1, -1]) cube([ft(SB_L / 2) + 1, ft(SB_H) + 2, ft(3)]);
    }
}
else if (PART == "signframe") signframe();
else if (PART == "roofsteel") roofsteel();
else if (PART == "arrester") arrester();
else if (PART == "tower") tower();
else if (PART == "mgset") mgset();
else if (PART == "list") list_parts();
