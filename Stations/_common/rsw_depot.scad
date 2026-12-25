// =====================================================================
//  rsw_depot.scad - shared builder for Milwaukee Road (C.M.&St.P.) depots
//  Rib Side Works, 24 Nov 2026.  First-shape models from the 1919 Album of
//  Depot Plans and the MPL station drawings.  NOT cut into print sections.
//
//  A station file sets SCALE (29 G, 48 O, 87 HO) and calls depot(...) with
//  data in FEET.  x = along the track, y = 0 is the TOWN side, the TRACK
//  side is +y.  z = 0 is grade.
//
//  Colour: PAINTS / paint() follow the RSW convention, so make_glb.py and
//  station_glb.py build the .glb in colour (one piece per paint, exported
//  with -D PAINT="<name>").  PAINT = "" draws everything.
//
//  Data formats
//   blocks : [x0, len, y0, wid, plate_h, rise_per_ft, roof, overhang, siding]
//            roof 0 hip, 1 gable (ridge along x), 2 gable (ridge along y),
//                 3 hip with bell-cast kick at the eave, 4 flat (tar and gravel), 5 none (station file draws its own)
//            siding 0 lap/drop siding, 1 stucco, 2 brick, 3 stone
//   pavs   : [x0, len, y0, wid, plate_h, rise_per_ft, roof, overhang, posts_x, posts_y]
//            open pavilion on posts (roof as blocks)
//   wins   : [x, side, w, h, sill, blk]   side 0 town, 1 track, 2 x-min end, 3 x-max end
//            x is the centre along that wall (for ends: y); blk = block index (default the main block)
//   doors  : [x, side, w, h, type, blk]   type 0 passenger, 1 double/baggage, 2 freight slider
//   bays   : [x, side, w, d, blk]         three-sided operator's bay
//   chims  : [x, y, top_z]
//   plat   : [x0, len, wid, height] platform along the track side (0 = none)
//   rooms  : [x0, len, kind]  rooms along the main block, x0 relative to the block start (Tom 13 Dec 2026:
//            every building gets an interior). kind 0 general waiting room, 1 agent / ticket office,
//            2 baggage and express, 3 freight room, 4 women's waiting room, 5 living quarters, 6 empty / store.
//            [] = a best-guess layout from the block length (ESTIMATE): waiting room at x = 0 (the
//            passenger end), agent's office next, baggage / freight room at the far end.
//  Switches: DEPOT_INTERIOR = true hollows the walls (cut window and door openings), lays a floor and draws
//            partitions, benches, ticket counter, stove and freight-room fittings.  DEPOT_ROOF = false
//            leaves off roofs and ceilings so the rooms can be seen from above (viewer 'inside' models).
// =====================================================================

PAINT = "";
// Default depot colours (Tom 24 Nov 2026): Milwaukee Road standard light gray
// body with dark gray trim. Depots with colour photos set their own colours.
COL_BODY  = "#BDBDB6";   // light gray siding
COL_TRIM  = "#55585A";   // dark gray trim, brackets, corner boards, water table
COL_ROOF  = "#4E4A46";   // dark shingles
COL_STUC  = "#D8CDB2";   // stucco / cement plaster
COL_BRICK = "#8E4A36";
COL_STONE = "#9A8F7E";
COL_GLASS = "#BFD6E0";   // light clear glass (Tom 18 Dec 2026; was #3F5866 dark blue)
COL_DOOR  = "#4A2E1C";
COL_FOUND = "#A8A398";
COL_PLAT  = "#8E8A84";
COL_SASH  = COL_TRIM;    // window sash and frames (set per depot when photos show a different colour)
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
GLASS_ALPHA = 0.15;      // see-through glass in OpenSCAD (Tom 18 Dec 2026); the GLB glass is see-through too (make_glb P_LOOK)
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }

function ft(v) = v * 304.8 / SCALE;
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

FLOOR = 1.5;    // floor above grade (ft) unless a station sets it
DEPOT_INTERIOR = true;   // hollow walls + rooms and furniture (Tom 13 Dec 2026); a station that draws its own interior sets false
DEPOT_ROOF = true;       // false = no roofs or ceilings, to look into the rooms
DEPOT_BRACKETS = true;   // false = no eave brackets from the builder; the station draws its own (Mayville, 22 Dec 2026)
GABLE_OUT = 1;           // how far a gable roof runs past the end walls, ft; a station sets its own from its drawing (22 Dec 2026)
// Lap siding, shingle rows and corbel brackets (Tom 24 Dec 2026, trial on Algona). Board and row sizes are ESTIMATES.
DEPOT_LAP = true;        // lap siding on frame walls (siding 0); false where the station draws its own boards (x_batten)
DEPOT_SHINGLES = true;   // rows of shingles on sloping roofs; false = smooth (metal, tar and gravel)
DEPOT_CORBELS = true;    // curved corbel brackets under wide eaves; false = the plain wedges used until 24 Dec 2026
BRK_WALLS = [0];         // kinds of wall that get eave brackets: 0 frame, 1 stucco, 2 brick, 3 stone. A brick station whose photo or drawing shows them sets [0, 2]
BRK_STEP = 7;            // about how far apart the brackets stand, ft
BRK_MAX = 3.2;           // longest drop of a bracket, ft
LAP_H = 0.42;            // siding exposure, ft (5 in)
LAP_D = 0.12;            // how far a board's lower edge stands off the wall, ft (under the 0.15 ft belt and water table)
LAP_Z0 = 0.5;            // where the siding starts above grade, ft; a station with its own band of boards at the foot sets the top of the band
SHG = 0.45;              // shingle exposure up the slope, ft (5 1/2 in)
SHG_D = 0.10;            // thickness of a shingle's lower edge, ft
CHIM_FLUE = 0.67;        // flue opening, ft square (8 in, ESTIMATE), 2 ft deep; 0 = solid chimneys as before 24 Dec 2026
// Freight doors (Tom 24 Dec 2026). The company sheets show upright boards on the frame depots (sheets 1, 5, 20, 22) and wood panels on
// the brick and stucco ones (Muscoda, Menomonie, Mosinee, Fond du Lac). None shows the X brace the builder drew until now.
FREIGHT_DOOR = "auto";   // "auto" = boards on frame walls, panels on masonry; "boards", "panel" or "x" where a photo or sheet shows it
FREIGHT_TRANSOM = true;  // small windows over a freight door where they fit under the eave; false where the sheet shows none
WALL = 0.75;        // wall thickness (ft) when DEPOT_INTERIOR
WAIN  = 4;      // wainscot / belt height above the floor

// ---- lap siding ------------------------------------------------------
// section of the boards, [out from the wall, up], from the foot of the wall
function lap_pts(h, z0 = 0.5) = let (n = max(1, ceil((h - z0) / LAP_H))) concat([[-0.05, z0]],
    [for (k = [0 : n - 1], e = [0, 1]) e == 0 ? [LAP_D, z0 + k * LAP_H] : [0.015, z0 + (k + 1) * LAP_H]], [[-0.05, z0 + n * LAP_H]]);
// boards along a wall of length l, drawn like on_face: x along the wall from its centre, y up, z out
module lap_strip(l, h, z0 = 0.5) translate([-ft(l / 2), 0, 0]) intersection() {
    rotate([0, 90, 0]) mirror([1, 0, 0]) linear_extrude(ft(l)) polygon([for (p = lap_pts(h, z0)) [ft(p[0]), ft(p[1])]]);
    translate([0, 0, -ft(1)]) cube([ft(l), ft(h), ft(2)]); }
// the places on wall s of block i that the siding and the belt leave free: [centre, half width, bottom, top]
// an opening listed under another block counts too when both walls stand in one line
function wall_at(B, s) = s == 0 ? B[2] : s == 1 ? B[2] + B[3] : s == 2 ? B[0] : B[0] + B[1];
function same_wall(blocks, i, k, s) = abs(wall_at(blocks[i], s) - wall_at(blocks[k], s)) < 0.3;
// a freight door gets its row of small windows if they clear the eave and any window above
function eave_at(B, s) = B[6] == 5 ? 0 : B[6] == 4 ? B[4] - 0.6 : (B[6] == 1 && s > 1) || (B[6] == 2 && s < 2) ? B[4] : B[4] - B[7] * B[5] - 0.6;
function has_tr(o, wins, blocks, main) = o[4] != 2 || (FREIGHT_TRANSOM && FREIGHT_DOOR != "x" && (let (k = o[5] == undef ? main : o[5], t = FLOOR + o[3])
    t + 1.75 <= eave_at(blocks[k], o[1]) && len([for (v = wins) if (v[1] == o[1] && (v[5] == undef ? main : v[5]) == k && abs(v[0] - o[0]) < (v[2] + o[2]) / 2 + 0.7 && v[4] + v[3] > t && v[4] - 0.4 < t + 1.75) 1]) == 0));
function wall_ops(i, s, wins, doors, bays, blocks, main) = concat(
    [for (o = wins) if (o[1] == s && same_wall(blocks, i, o[5] == undef ? main : o[5], s)) [o[0], o[2] / 2 + 0.3, o[4] - 0.35, o[4] + o[3] + 0.5]],
    [for (o = doors) if (o[1] == s && same_wall(blocks, i, o[5] == undef ? main : o[5], s)) [o[0], o[2] / 2 + 0.35, 0, FLOOR + o[3] + (has_tr(o, wins, blocks, main) ? 1.65 : 0.35)]],
    [for (o = bays) let (k = o[4] == undef ? main : o[4]) if (o[1] == s && same_wall(blocks, i, k, s)) [o[0], o[2] / 2, 0, bay_top(blocks[k], blocks[k][4])]]);
module ops_cut(B, s, ops) for (o = ops) on_face(B, o[0], s) translate([-ft(o[1]), ft(o[2]), -ft(0.8)]) cube([ft(2 * o[1]), ft(o[3] - o[2]), ft(1.6)]);
module block_lap(blocks, i, wins, doors, bays, main) { B = blocks[i]; k = B[6]; pl = B[4];
    if (DEPOT_LAP && B[8] == 0) paint("walls") difference() {
        for (s = [0 : 3]) { l = s < 2 ? B[1] : B[3]; m = s < 2 ? B[0] + l / 2 : B[2] + l / 2;
            gab = DEPOT_ROOF && ((k == 1 && s > 1) || (k == 2 && s < 2));                       // this wall runs up into a gable
            slope = k == 5 ? s < 2 : k == 4 ? false : k == 3 || k == 0 || !((k == 1 && s > 1) || (k == 2 && s < 2));
            h = gab ? pl + B[5] * l / 2 - 0.1 : slope ? pl - B[7] * B[5] - 0.5 : pl - (k == 4 ? 0.1 : 0);
            if (h > 2) on_face(B, m, s) if (gab) intersection() { lap_strip(l, h, LAP_Z0);
                translate([0, 0, -ft(1)]) linear_extrude(ft(2)) polygon([for (p = [[-l / 2, 0], [l / 2, 0], [l / 2, pl], [0, pl + B[5] * l / 2], [-l / 2, pl]]) [ft(p[0]), ft(p[1])]]); }
              else lap_strip(l, h, LAP_Z0); }
        for (s = [0 : 3]) ops_cut(B, s, wall_ops(i, s, wins, doors, bays, blocks, main));
        for (j = [0 : len(blocks) - 1]) if (j != i) let (K = blocks[j]) fbox(K[0] + 0.02, K[2] + 0.02, 0, K[1] - 0.04, K[3] - 0.04, K[4]); } }

// ---- shingles --------------------------------------------------------
// rows of shingles between two points of a roof section, [across, up], going up the slope: a saw-tooth line
function shg_line(a, b) = let (L = norm(b - a), n = max(1, round(L / SHG)))
    [for (i = [0 : n - 1], e = [0, 1]) let (q = a + (b - a) * (i + e) / n) [q[0], q[1] + (e == 0 ? SHG_D : 0.01)]];
// closed roof shape from level rings: outline X, Y, L, W drawn in by p[0] at height p[1], for each p of the profile P
module ring_roof(X, Y, L, W, P) { n = len(P);
    pts = [for (p = P) each let (a = min(p[0], L / 2 - 0.05, W / 2 - 0.05)) [[X + a, Y + a, p[1]], [X + L - a, Y + a, p[1]], [X + L - a, Y + W - a, p[1]], [X + a, Y + W - a, p[1]]]];
    polyhedron([for (p = pts) [ft(p[0]), ft(p[1]), ft(p[2])]], concat([[0, 1, 2, 3]], [[4 * n - 1, 4 * n - 2, 4 * n - 3, 4 * n - 4]],
        [for (i = [0 : n - 2], k = [0 : 3]) let (m = (k + 1) % 4) each [[4 * i + k, 4 * (i + 1) + k, 4 * (i + 1) + m], [4 * i + k, 4 * (i + 1) + m, 4 * i + m]]]), convexity = 4); }

// ---- roofs -----------------------------------------------------------
// solid roof shell: hull of the eave outline and the ridge
module roof_solid(x0, l, y0, w, eave, rise, kind, t = 0.6) {
    run = (kind == 2 ? l : w) / 2;
    ridge = eave + rise * run;
    if (kind == 4) fbox(x0, y0, eave, l, w, t * 1.5);
    else if (DEPOT_SHINGLES && rise > 0.12 && kind == 1) for (s = [0, 1]) translate([ft(x0), ft(s ? y0 + w : y0), 0]) mirror([0, s, 0])
        rotate([90, 0, 90]) linear_extrude(ft(l)) polygon([for (p = concat([[0, eave]], shg_line([0, eave + t], [run, ridge + t]), [[run + 0.05, ridge + t], [run + 0.05, ridge]])) [ft(p[0]), ft(p[1])]]);
    else if (DEPOT_SHINGLES && rise > 0.12 && kind == 2) mirror([1, -1, 0]) roof_solid(y0, w, x0, l, eave, rise, 1, t);      // ridge across the track: the same roof turned
    else if (DEPOT_SHINGLES && rise > 0.12) let (r = min(l, w) / 2)
        ring_roof(x0, y0, l, w, concat([[0, eave]], shg_line([0, eave + t], [r - 0.05, eave + t + (l >= w ? rise * run * (r - 0.05) / r : (ridge - eave) * (r - 0.05) / r)])));
    else if (kind == 1) for (s = [0, 1]) hull() {          // two slopes, open gable ends
        fbox(x0, s ? y0 + w - 0.1 : y0, eave, l, 0.1, t); fbox(x0, y0 + w / 2 - 0.05, ridge, l, 0.1, t); }
    else if (kind == 2) for (s = [0, 1]) hull() {
        fbox(s ? x0 + l - 0.1 : x0, y0, eave, 0.1, w, t); fbox(x0 + l / 2 - 0.05, y0, ridge, 0.1, w, t); }
    else hull() {
        fbox(x0, y0, eave, l, w, t);
        if (l >= w) fbox(x0 + w / 2, y0 + w / 2 - 0.05, ridge, max(l - w, 0.1), 0.1, t);
        else fbox(x0 + l / 2 - 0.05, y0 + l / 2, ridge, 0.1, max(w - l, 0.1), t);
    }
}
// a roof hipped at its outer end xo that runs square into a taller roof: its eaves stop at xe and its ridge at xr (was drawn smooth in the station files; Tom 24 Dec 2026)
module half_hip_roof(xo, xe, xr, y0, w, eave, rise) { m = xe > xo ? 0 : 1; X = m ? -xo : xo; E = m ? -xe : xe; Q = m ? -xr : xr; top = eave + rise * w / 2;
    if (DEPOT_SHINGLES && rise > 0.12) mirror([m, 0, 0]) intersection() {
        ring_roof(X, y0, max(Q, E) - X + w, w, concat([[0, eave]], shg_line([0, eave + 0.6], [w / 2 - 0.05, top + 0.6])));
        translate([0, ft(y0 + w + 1), 0]) rotate([90, 0, 0]) linear_extrude(ft(w + 2)) polygon([for (p = [[X - 1, eave - 1], [E, eave - 1], [E, eave], [Q, top], [Q, top + 2], [X - 1, top + 2]]) [ft(p[0]), ft(p[1])]]); }
    else { s = m ? -1 : 1; a = xo + s * w / 2; hull() { fbox(min(xo, xe), y0, eave, abs(xe - xo), w, 0.6); fbox(min(a, xr), y0 + w / 2 - 0.05, top, abs(xr - a), 0.1, 0.6); } } }
module roof(x0, l, y0, w, plate, rise, kind, ov) {
  if (kind != 5) {
    // eave line sits ov*rise below the plate; kind 3 adds a flatter kick
    eave = plate - (kind == 4 ? 0 : ov * rise);
    paint("roof") {
        if (kind == 3) {      // bell-cast hip: a flatter skirt over the eaves, then the steep roof (one closed shape since 22 Dec 2026)
            L = l + 2 * ov; W = w + 2 * ov; run = min(L, W) / 2; X = x0 - ov; Y = y0 - ov;
            ridge = eave + ov * rise * 0.45 + rise * 1.25 * run;              // same eave and ridge heights as before
            q = min(ov + 1, run * 0.6); zq = eave + 0.78 * (ridge - eave) * q / run;   // where the flare ends
            if (DEPOT_SHINGLES) ring_roof(X, Y, L, W, concat([[0, eave]], shg_line([0, eave + 0.4], [q, zq + 0.6]), shg_line([q, zq + 0.6], [run - 0.05, ridge + 0.6])));
            else { hull() { fbox(X, Y, eave, L, W, 0.4); fbox(X + q, Y + q, zq, L - 2 * q, W - 2 * q, 0.6); }
            hull() { fbox(X + q, Y + q, zq, L - 2 * q, W - 2 * q, 0.6);
                     fbox(X + run - 0.05, Y + run - 0.05, ridge, max(L - 2 * run, 0.1), max(W - 2 * run, 0.1), 0.6); } }
        } else if (kind == 1) roof_solid(x0 - GABLE_OUT, l + 2 * GABLE_OUT, y0 - ov, w + 2 * ov, eave, rise, 1);
        else if (kind == 2) roof_solid(x0 - ov, l + 2 * ov, y0 - 1, w + 2, eave, rise, 2);
        else roof_solid(x0 - ov, l + 2 * ov, y0 - ov, w + 2 * ov, eave, rise, kind);
    }
    // boxed eave (fascia and soffit) along the eave sides only; on a gable roof the gable ends
    // stay open to the rake (27 Nov 2026 - it used to run round the gable ends as a shelf)
    if (kind == 1) paint("trim") for (s = [0, 1]) fbox(x0 - GABLE_OUT, s ? y0 + w - 0.3 : y0 - ov, eave - 0.6, l + 2 * GABLE_OUT, ov + 0.3, 0.6);
    else if (kind == 2) paint("trim") for (s = [0, 1]) fbox(s ? x0 + l - 0.3 : x0 - ov, y0 - 1, eave - 0.6, ov + 0.3, w + 2, 0.6);
    else if (kind != 4) paint("trim") fbox(x0 - ov, y0 - ov, eave - 0.6, l + 2 * ov, w + 2 * ov, 0.6);   // hip roofs: all round
  }
}
// gable infill walls for gable roofs
module gable_ends(x0, l, y0, w, plate, rise, kind, sid) {
    if (kind == 1) for (x = [x0, x0 + l - 0.5]) wall_paint(sid)
        translate([ft(x), ft(y0), ft(plate)]) rotate([90, 0, 90]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(w), 0], [ft(w / 2), ft(rise * w / 2)]]);
    if (kind == 2) for (y = [y0, y0 + w - 0.5]) wall_paint(sid)
        translate([ft(x0), ft(y + 0.5), ft(plate)]) rotate([90, 0, 0]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(l), 0], [ft(l / 2), ft(rise * l / 2)]]);
}
module wall_paint(s) { paint(s == 1 ? "stucco" : s == 2 ? "brick" : s == 3 ? "stone" : "walls") children(); }

// eave bracket drawn outward along +y from the wall line, hanging from the soffit; d = reach, h = drop.
// Corbel bracket (Tom 24 Dec 2026): leg on the wall, arm under the soffit, quarter-round brace, turned drop and rounded nose
module bracket(d, h) if (DEPOT_CORBELS) rotate([90, 0, 90]) linear_extrude(ft(0.42), center = true) {
    a = d - 0.3; b = max(h - 0.5, 0.5); q = min(0.3, a * 0.3, b * 0.3);
    square([ft(0.3), ft(h)]);
    translate([0, ft(h - 0.3)]) square([ft(d), ft(0.35)]);
    intersection() { translate([ft(0.1), ft(0.3)]) square([ft(a + 0.02), ft(b)]);
        translate([ft(0.1 + a), ft(0.3)]) difference() { scale([a, b]) circle(r = ft(1), $fn = 32); scale([a - q, b - q]) circle(r = ft(1), $fn = 32); } }
    translate([ft(0.17), ft(0.06)]) circle(r = ft(0.22), $fn = 12);
    translate([ft(d - 0.1), ft(h - 0.24)]) circle(r = ft(0.2), $fn = 12); }
else rotate([90, 0, 90])
    linear_extrude(ft(0.3), center = true) polygon([[0, 0], [0, ft(h + 0.05)], [ft(d), ft(h + 0.05)], [ft(d), ft(h - 0.3)], [ft(0.35), ft(0.2)]]);
// where the brackets of a wall go: about step apart from a to b, each moved up to 2.5 ft to clear wall; [place, drop].
// Over an opening too wide to step round, the short drop is used if it clears the head, or the bracket is left out.
function brk_list(a, b, step, ops, sof, h) = let (n = max(1, round((b - a) / step)))
    [for (i = [0 : n]) let (x = a + i * (b - a) / n,
        hit = function (v, drop) len([for (o = ops) if (abs(v - o[0]) < o[1] + 0.4 && o[3] > sof - drop) 1]) > 0,
        ok = [for (e = [0, 0.5, -0.5, 1, -1, 1.5, -1.5, 2, -2, 2.5, -2.5]) if (x + e >= a - 0.01 && x + e <= b + 0.01 && !hit(x + e, h)) x + e])
        if (len(ok) > 0 || !hit(x, 1.4)) [len(ok) > 0 ? ok[0] : x, len(ok) > 0 ? h : 1.4]];

// ---- the building blocks -------------------------------------------------
module block(b, open = [], ops = [[], [], [], []], others = []) {        // open = [[x, side, half width, top], ...] places behind a bay, where the belt is cut away
    // ops = openings on each wall (wall_ops): the belt stops at their frames and the brackets keep clear; others = the other blocks
    x0 = b[0]; l = b[1]; y0 = b[2]; w = b[3]; plate = b[4]; rise = b[5]; kind = b[6]; ov = b[7]; sid = b[8];
    if (!DEPOT_INTERIOR) wall_paint(sid) fbox(x0, y0, 0.5, l, w, plate - 0.5);
    if (sid == 0) paint("trim") {                                   // belt course, water table, corner boards
        // rings round the walls (16 Dec 2026: were solid slabs, which floored over every interior)
        for (z = [[FLOOR + WAIN - 0.2, 0.35], [0.5, 0.4]]) difference() {
            fbox(x0 - 0.15, y0 - 0.15, z[0], l + 0.3, w + 0.3, z[1]);
            fbox(x0 + 0.1, y0 + 0.1, z[0] - 0.1, l - 0.2, w - 0.2, z[1] + 0.2);
            for (o = open) if (z[0] > FLOOR) fbox(o[0] - o[2], o[1] == 1 ? y0 + w - 0.5 : y0 - 0.5, FLOOR, 2 * o[2], 1, o[3] - FLOOR);
            if (z[0] > FLOOR) for (s = [0 : 3]) ops_cut(b, s, [for (o = ops[s]) if (o[2] < z[0] + z[1] && o[3] > z[0]) [o[0], o[1] - 0.05, z[0] - 1, z[0] + 1]]); }
        for (x = [x0 - 0.25, x0 + l - 0.15], y = [y0 - 0.25, y0 + w - 0.15]) fbox(x, y, 0.5, 0.4, 0.4, plate - 0.5);
    }
    // brackets under wide eaves, hung from the underside of the boxed eave (soffit). Until 27 Nov 2026
    // they were drawn up to the wall plate, which on a steep roof came up through the shingles (Sparta).
    if (DEPOT_BRACKETS && len(search(sid, BRK_WALLS)) > 0 && ov >= 2 && kind != 5) paint("trim") {
        soffit = plate - (kind == 4 ? 0 : ov * rise) - 0.6;
        d = ov * (DEPOT_CORBELS ? 0.88 : 0.8);                                        // reach
        h = DEPOT_CORBELS ? max(1.4, min(BRK_MAX, d * 1.2, soffit - FLOOR - 5)) : 1.6;      // drop
        free = function (x, y) len([for (K = others) if (x > K[0] - 0.3 && x < K[0] + K[1] + 0.3 && y > K[2] - 0.3 && y < K[2] + K[3] + 0.3 && K[4] > soffit - 2) 1]) == 0;
        if (kind != 2) for (s = [0, 1], q = brk_list(x0 + 0.6, x0 + l - 0.6, BRK_STEP, ops[s], soffit, h)) if (free(q[0], s ? y0 + w + 0.5 : y0 - 0.5))     // eaves along the track
            translate([ft(q[0]), s ? ft(y0 + w) : ft(y0), ft(soffit - q[1])]) rotate([0, 0, s ? 0 : 180]) bracket(d, q[1]);
        if (kind != 1) for (s = [0, 1], q = brk_list(y0 + 0.6, y0 + w - 0.6, BRK_STEP, ops[s + 2], soffit, h)) if (free(s ? x0 + l + 0.5 : x0 - 0.5, q[0]))   // eaves on the ends (hip, cross gable, flat)
            translate([s ? ft(x0 + l) : ft(x0), ft(q[0]), ft(soffit - q[1])]) rotate([0, 0, s ? -90 : 90]) bracket(d, q[1]);
    }
    paint("foundation") fbox(x0, y0, 0, l, w, 0.5);
    if (DEPOT_ROOF) { roof(x0, l, y0, w, plate, rise, kind, ov);
                     gable_ends(x0, l, y0, w, plate, rise, kind, sid); }
}
module pavilion(p) {
    x0 = p[0]; l = p[1]; y0 = p[2]; w = p[3]; plate = p[4]; nx = p[8]; ny = p[9];
    paint("trim") for (i = [0 : nx - 1], j = [0 : ny - 1])
        fbox(x0 + 0.3 + i * (l - 1.6) / max(nx - 1, 1), y0 + 0.3 + j * (w - 1.6) / max(ny - 1, 1), 0, 1, 1, plate);
    paint("trim") { fbox(x0, y0, plate - 1, l, 0.8, 1); fbox(x0, y0 + w - 0.8, plate - 1, l, 0.8, 1); }
    if (DEPOT_ROOF) roof(x0, l, y0, w, plate, p[5], p[6], p[7]);
}

// ---- openings ------------------------------------------------------------
// place a child drawn in the x-z plane (x along the wall, z up) on a wall face
module on_face(B, x, side) {
    x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3];
    if (side == 0) translate([ft(x), ft(y0) - 0.01, 0]) rotate([90, 0, 0]) children();
    if (side == 1) translate([ft(x), ft(y0 + w) + 0.01, 0]) rotate([90, 0, 180]) children();
    if (side == 2) translate([ft(x0) - 0.01, ft(x), 0]) rotate([90, 0, -90]) children();
    if (side == 3) translate([ft(x0 + l) + 0.01, ft(x), 0]) rotate([90, 0, 90]) children();
}
module window(w, h, sill) {
    translate([-ft(w) / 2, ft(sill), 0]) {
        paint("glass") cube([ft(w), ft(h), ft(0.08)]);
        paint("sash") {
            translate([-ft(0.35), -ft(0.35), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.35)]);
            translate([-ft(0.35), ft(h), 0]) cube([ft(w + 0.7), ft(0.5), ft(0.3)]);
            for (x = [-ft(0.3), ft(w)]) translate([x, 0, 0]) cube([ft(0.3), ft(h), ft(0.25)]);
            translate([0, ft(h) / 2 - ft(0.08), 0]) cube([ft(w), ft(0.16), ft(0.2)]);
        }
    }
}
module door(w, h, type, tr = false, sid = 0) {          // tr = small windows over a freight door (the other doors always have them); sid = kind of wall, for the freight door
    fd = type != 2 ? "" : FREIGHT_DOOR == "auto" ? (sid == 0 || sid == 4 ? "boards" : "panel") : FREIGHT_DOOR;
    top = type != 2 || tr;
    translate([-ft(w) / 2, ft(FLOOR), 0]) {
        paint("doors") { cube([ft(w), ft(h), ft(fd == "panel" ? 0.03 : fd == "boards" ? 0.08 : 0.15)]);
            if (fd == "boards") let (n = max(4, round(w / 0.5))) for (i = [0 : n - 1])                       // upright boards, about 6 in
                translate([ft(i * w / n + 0.035), 0, 0]) cube([ft(w / n - 0.07), ft(h), ft(0.16)]);
            if (fd == "panel") { for (x = [0, w / 2 - 0.22, w - 0.44]) translate([ft(x), 0, 0]) cube([ft(0.44), ft(h), ft(0.2)]);      // two tall panels over two short ones
                for (y = [0, h * 0.36, h - 0.5]) translate([0, ft(y), 0]) cube([ft(w), ft(0.5), ft(0.2)]); } }
        paint("trim") {
            for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + (top ? 1.4 : 0)), ft(0.25)]);
            translate([-ft(0.35), ft(h + (top ? 1.3 : 0)), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.3)]);
            if (type == 1) translate([ft(w) / 2 - ft(0.07), 0, 0]) cube([ft(0.14), ft(h), ft(0.25)]);
            if (type == 2 && top) { translate([0, ft(h), 0]) cube([ft(w), ft(0.18), ft(0.25)]);                        // head rail and bars of the small windows
                let (n = max(3, round(w / 1.5))) for (i = [1 : n - 1]) translate([ft(i * w / n - 0.06), ft(h + 0.18), 0]) cube([ft(0.12), ft(1.12), ft(0.18)]); }
            if (fd == "x") for (k = [0, 1]) hull() { translate([k ? ft(w - 0.3) : 0, 0, ft(0.15)]) cube([ft(0.3), ft(0.3), ft(0.06)]);
                                                        translate([k ? 0 : ft(w - 0.3), ft(h - 0.3), ft(0.15)]) cube([ft(0.3), ft(0.3), ft(0.06)]); }
        }
        if (top) paint("glass") translate([0, ft(h + 0.2), 0]) cube([ft(w), ft(1), ft(0.08)]);
    }
}
// The bay stops under the boxed eave (Tom 22 Dec 2026). Before that its walls ran up to the wall plate, which on
// a sloping eave came out through the shingles. A bay deeper than the eave gets a thin roof over the part that
// shows. Gable-end (roof 2), flat (4) and own-roof (5) blocks have no eave over the bay and are as before.
// BAY_UNDER_EAVE = false in a station file gives the old full-height bay.
BAY_UNDER_EAVE = true;
function bay_top(B, plate) = BAY_UNDER_EAVE && (B[6] == 0 || B[6] == 1 || B[6] == 3)
    ? min(plate - 0.3, B[4] - B[7] * B[5] - 0.55) : plate - 0.3;
// Real windows in the bay (Tom 22 Dec 2026): framed sash in the front and in both slanted sides, a second row on a
// two-storey bay, and - with DEPOT_INTERIOR - a hollow bay open to the office. Before, it was a solid block with one
// flat pane. Number and size of the windows are worked out from the bay's width and depth: an ESTIMATE unless a plan
// says otherwise. BAY_WINDOWS = false in a station file gives the old bay.
BAY_WINDOWS = true;
// a station that draws its own bay sets BAY_TOP (the 22 Dec ones); the shared builder then leaves the wall behind it alone.
// Do not give BAY_TOP a value here: it would be worked out before the station's own sizes are known.
function bay_opens() = BAY_WINDOWS && DEPOT_INTERIOR && is_undef(BAY_TOP);
BAY_T = 0.45;       // bay wall thickness, ft
function bay_low(top)  = FLOOR + max(1, min(2.8, top - 0.6 - FLOOR - 4.5));          // sill; lower under a low eave
function bay_rows(top) = let (z = bay_low(top)) top - FLOOR >= 15.5
    ? [[z, 5.5], [top - 5.4, 4.5]] : [[z, min(5.5, top - 0.9 - z)]];                  // [sill, height]
// is an opening hidden behind a bay? (it is then left out: the wall is open there)
function in_bay(o, sill, bays, blocks, main) = bay_opens() && len([for (b = bays) let (K = b[4] == undef ? main : b[4])
    if (b[1] == o[1] && K == (o[5] == undef ? main : o[5]) && abs(b[0] - o[0]) < b[2] / 2 - 0.4 && sill < bay_top(blocks[K], blocks[K][4]) - 0.5) 1]) > 0;
// the windows of a bay: [centre x, y, turn, width]
function bay_list(w, d) = let (f = w - 1.4 * d, ls = d * 1.2207,
    n = f >= 8.6 ? 3 : f >= 5.3 ? 2 : 1,                                             // windows across the front
    fw = n == 1 ? min(f - 1.3, 3.2) : (f - 1.3 - 0.8 * (n - 1)) / n,
    sw = min(2.2, ls - 1.6))                                                         // one in each slanted side
    concat([for (i = [0 : n - 1]) if (fw >= 0.8) [(i - (n - 1) / 2) * (fw + 0.8), d, 180, fw]],
           sw >= 0.8 ? [for (k = [-1, 1]) [k * (w / 2 - 0.35 * d), d / 2, 180 - k * atan(1 / 0.7), sw]] : []);
// window openings only, for a station that hollows the bay itself (Sparta): stops at the wall face, so frames stay
module bay_holes(B, x, side, w, d, plate) let (top = bay_top(B, plate)) translate([ft(x), ft(side == 1 ? B[2] + B[3] : B[2]), 0]) mirror([0, side == 1 ? 0 : 1, 0])
    for (r = bay_rows(top), o = bay_list(w, d)) if (r[1] > 1) translate([ft(o[0]), ft(o[1]), ft(r[0])]) rotate([90, 0, o[2]])
        translate([-ft(o[3] / 2), 0, -ft(BAY_T + 0.3)]) cube([ft(o[3]), ft(r[1]), ft(BAY_T + 0.3) + 0.005]);
module bay(B, x, side, w, d, plate, sid) { if (BAY_WINDOWS) bay_glazed(B, x, side, w, d, plate, sid); else bay_plain(B, x, side, w, d, plate, sid); }
module bay_glazed(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];
    top = bay_top(B, plate);  f = w - 1.4 * d;
    W = bay_list(w, d);
    P = [[-w / 2, 0], [w / 2, 0], [f / 2, d], [-f / 2, d]];
    module shape(grow = 0) offset(delta = ft(grow)) polygon([for (p = P) [ft(p[0]), ft(p[1])]]);
    module room() offset(delta = -ft(BAY_T)) polygon([for (p = [[-w / 2, -2], [w / 2, -2], P[1], P[2], P[3], P[0]]) [ft(p[0]), ft(p[1])]]);
    module at(o, z) translate([ft(o[0]), ft(o[1]), ft(z)]) rotate([90, 0, o[2]]) children();
    module front() intersection() { children(); translate([-ft(w), 0, 0]) cube([ft(2 * w), ft(2 * d), ft(top + 5)]); }   // nothing behind the wall line
    translate([ft(x), ft(yb), 0]) mirror([0, side == 1 ? 0 : 1, 0]) {
        wall_paint(sid) difference() {
            translate([0, 0, ft(0.5)]) linear_extrude(ft(top - 0.5)) shape();
            if (DEPOT_INTERIOR) {
                translate([0, 0, ft(FLOOR)]) linear_extrude(ft(top - FLOOR + (DEPOT_ROOF ? -0.3 : 1))) room();
                for (r = bay_rows(top), o = W) if (r[1] > 1) at(o, r[0]) translate([-ft(o[3] / 2), 0, -ft(BAY_T + 0.3)]) cube([ft(o[3]), ft(r[1]), ft(BAY_T + 0.5)]);
            }
        }
        if (DEPOT_LAP && sid == 0) paint("walls") front() difference() {                 // the same boards on the bay
            for (k = [0 : ceil((top - 0.5) / LAP_H) - 1]) let (z = 0.5 + k * LAP_H, e = min(LAP_H, top - z)) if (e > 0.05) translate([0, 0, ft(z)]) hull() {
                linear_extrude(ft(0.02)) shape(LAP_D); translate([0, 0, ft(e - 0.02)]) linear_extrude(ft(0.02)) shape(0.015); }
            translate([0, 0, ft(0.4)]) linear_extrude(ft(top)) offset(delta = -ft(0.1)) shape();
            for (r = bay_rows(top), o = W) if (r[1] > 1) at(o, r[0]) translate([-ft(o[3] / 2 + 0.3), -ft(0.35), -ft(BAY_T + 0.3)]) cube([ft(o[3] + 0.6), ft(r[1] + 0.85), ft(BAY_T + 0.6)]);
        }
        if (DEPOT_INTERIOR) paint("doors") translate([0, 0, ft(FLOOR - 0.05)]) linear_extrude(ft(0.07)) intersection() { room(); translate([-ft(w), -ft(WALL)]) square([ft(2 * w), ft(d + WALL)]); }
        for (r = bay_rows(top), o = W) if (r[1] > 1) at(o, 0) translate([0, 0, 0.01]) window(o[3], r[1], r[0]);
        if (sid == 0) paint("trim") front() {                                         // water table, belt, corner boards
            for (z = [[0.5, 0.4], [bay_low(top) - 0.75, 0.35]]) translate([0, 0, ft(z[0])]) linear_extrude(ft(z[1])) difference() { shape(0.12); shape(-0.1); }
            for (k = [-1, 1]) translate([ft(k * f / 2), ft(d), ft(0.5)]) linear_extrude(ft(top - 0.5)) circle(r = ft(0.22), $fn = 8);
        }
        if (top < plate - 0.3 && d > B[7]) paint("roof") translate([0, 0, ft(top - 0.02)]) linear_extrude(ft(0.3))
            polygon([for (p = [[-w / 2, 0], [w / 2, 0], [f / 2 + 0.3, d + 0.4], [-f / 2 - 0.3, d + 0.4]]) [ft(p[0]), ft(p[1])]]);
    }
}
module bay_plain(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];
    s = side == 1 ? 1 : -1;
    top = bay_top(B, plate);  f = w - 1.4 * d;  z0 = FLOOR + max(1, min(2.8, top - 0.6 - FLOOR - 4.5));  gh = min(5.5, top - 0.6 - z0);   // low eave: lower sill
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.7, s * d], [-w / 2 + d * 0.7, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(top - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    if (gh > 0.5) paint("glass") translate([ft(x), ft(yb + s * d) + s * 0.02, 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f) / 2 + ft(0.3), ft(z0), 0]) cube([ft(f - 0.6), ft(gh), ft(0.08)]);
    if (top < plate - 0.3 && d > B[7]) paint("roof") translate([ft(x), ft(yb), ft(top - 0.02)]) linear_extrude(ft(0.3))
        polygon([for (p = [[-w / 2, 0], [w / 2, 0], [f / 2 + 0.3, s * (d + 0.4)], [-f / 2 - 0.3, s * (d + 0.4)]]) [ft(p[0]), ft(p[1])]]);
}

// ---- the whole depot -------------------------------------------------------
module depot(blocks, pavs = [], wins = [], doors = [], bays = [], chims = [], plat = 0, main = 0, rooms = []) {
    B = blocks[main];
    for (i = [0 : len(blocks) - 1]) block(blocks[i], !bay_opens() ? [] : [for (o = bays) if ((o[4] == undef ? main : o[4]) == i && o[1] < 2)
        [o[0], o[1], o[2] / 2 - 0.6, bay_top(blocks[i], blocks[i][4])]], [for (s = [0 : 3]) wall_ops(i, s, wins, doors, bays, blocks, main)], [for (j = [0 : len(blocks) - 1]) if (j != i) blocks[j]]);
    for (i = [0 : len(blocks) - 1]) block_lap(blocks, i, wins, doors, bays, main);
    if (DEPOT_INTERIOR) {
        difference() {                                              // hollow walls of all blocks together
            for (b = blocks) wall_paint(b[8]) fbox(b[0], b[2], 0.5, b[1], b[3], b[4] - 0.5);
            for (b = blocks) fbox(b[0] + WALL, b[2] + WALL, FLOOR, b[1] - 2 * WALL, b[3] - 2 * WALL,
                                  b[4] - FLOOR - (DEPOT_ROOF ? 0.4 : -0.2));
            for (o = wins)  if (!in_bay(o, o[4], bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1])
                translate([-ft(o[2]) / 2, ft(o[4]), -ft(WALL + 0.5)]) cube([ft(o[2]), ft(o[3]), ft(WALL + 0.6)]);
            for (o = doors) if (!in_bay(o, FLOOR, bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1])
                translate([-ft(o[2]) / 2, ft(FLOOR), -ft(WALL + 0.5)]) cube([ft(o[2]), ft(o[3]), ft(WALL + 0.6)]);
            if (bay_opens()) for (o = bays) let (K = blocks[o[4] == undef ? main : o[4]]) on_face(K, o[0], o[1])                 // the office is open to its bay
                translate([-ft(o[2] / 2 - 0.6), ft(FLOOR), -ft(WALL + 0.5)]) cube([ft(o[2] - 1.2), ft(bay_top(K, K[4]) - 0.8 - FLOOR), ft(WALL + 0.6)]);
        }
        for (b = blocks) paint("doors") fbox(b[0] + WALL, b[2] + WALL, FLOOR - 0.05, b[1] - 2 * WALL, b[3] - 2 * WALL, 0.06);   // top 0.01 ft above the wall cut (17 Dec: coplanar faces rendered black)
        interior(blocks[main], rooms);
    }
    for (p = pavs) pavilion(p);
    for (o = wins)  if (!in_bay(o, o[4], bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = doors) if (!in_bay(o, FLOOR, bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) door(o[2], o[3], o[4], has_tr(o, wins, blocks, main), blocks[o[5] == undef ? main : o[5]][8]);
    for (o = bays)  let (K = blocks[o[4] == undef ? main : o[4]]) bay(K, o[0], o[1], o[2], o[3], K[4], K[8]);
    for (c = chims) let (f = CHIM_FLUE) {                              // brick chimney with a flue opening in the cap (Tom 24 Dec 2026)
        paint("chimney") difference() { union() { fbox(c[0] - 0.8, c[1] - 0.8, 4, 1.6, 1.6, c[2] - 4); fbox(c[0] - 1, c[1] - 1, c[2] - 0.5, 2, 2, 0.5); }
            if (f > 0) fbox(c[0] - f / 2, c[1] - f / 2, c[2] - 2, f, f, 3); }
        if (f > 0) paint("roof") fbox(c[0] - f / 2 - 0.05, c[1] - f / 2 - 0.05, c[2] - 2.05, f + 0.1, f + 0.1, 0.1); }      // dark bottom of the flue
    if (plat != 0) paint("platform") fbox(plat[0], B[2] + B[3], 0, plat[1], plat[2], plat[3]);
}

// ---- interiors (Tom 13 Dec 2026) ---------------------------------------------------------
// Best-guess fittings of a Milwaukee Road country depot: plaster partitions, wood floor, benches,
// coal stove, agent's desk with telegraph table, ticket counter, safe, baggage cart, freight scale,
// crates.  Colours use the existing paints (stucco = plaster, doors = wood, trim = iron) so the
// coloured GLB export needs no change.  Every interior is an ESTIMATE unless a plan says otherwise.
function default_rooms(l) = l <= 30 ? [[0, l * 0.62, 0], [l * 0.62, l * 0.38, 1]]
                          : l <= 50 ? [[0, l * 0.45, 0], [l * 0.45, l * 0.25, 1], [l * 0.70, l * 0.30, 3]]
                          :           [[0, l * 0.40, 0], [l * 0.40, l * 0.18, 1], [l * 0.58, l * 0.14, 2], [l * 0.72, l * 0.28, 3]];
module interior(B, rooms = []) {
    x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3]; plate = B[4];
    R = len(rooms) > 0 ? rooms : default_rooms(l);
    yi = y0 + WALL; wi = w - 2 * WALL; hi = plate - FLOOR - 0.4;
    for (i = [0 : len(R) - 1]) {
        r = R[i]; rx = x0 + r[0]; rl = r[1];
        if (i > 0) paint("stucco") {                                     // partition with a doorway in the middle
            fbox(rx - 0.2, yi, FLOOR, 0.4, wi / 2 - 1.75, hi);
            fbox(rx - 0.2, yi + wi / 2 + 1.75, FLOOR, 0.4, wi / 2 - 1.75, hi);
            fbox(rx - 0.2, yi + wi / 2 - 1.75, FLOOR + 7.5, 0.4, 3.5, max(hi - 7.5, 0.1));
        }
        room(r[2], rx + (i > 0 ? 0.2 : WALL), rl - (i > 0 ? 0.2 : WALL) - (i == len(R) - 1 ? WALL : 0.2), yi, wi, i == 0, i == len(R) - 1);
        if (i < len(R) - 1 && (r[2] == 0 || r[2] == 4) && R[i + 1][2] == 1)    // ticket window shelf into the office
            paint("doors") fbox(rx + rl - 0.9, yi + wi / 2 - 4, FLOOR + 3.4, 0.9, 2.2, 0.15);
    }
}
module bench(x, y, l, back = 1) {                                      // along x, seat 1.5 ft deep
    paint("doors") { fbox(x, y, FLOOR, l, 1.5, 1.4); fbox(x, back ? y + 1.3 : y, FLOOR, l, 0.2, 3); }
}
module room(kind, x, l, y, w, first, last) {
    if (kind == 0 || kind == 4) {                                       // waiting rooms
        bench(x + 1, y, min(l - 2, 14), 0);                             // along the town wall, back to the wall
        bench(x + 1, y + w - 1.5, min(l - 2, 14), 1);                   // along the track wall
        if (l > 16 && w > 14) { bench(x + 4, y + w / 2 - 1.5, l - 8, 0); bench(x + 4, y + w / 2, l - 8, 1); }
        paint("trim") { fbox(x + l / 2 - 1, y + w / 2 + (l > 16 ? 3.5 : -1), FLOOR, 2, 2, 3.2);   // coal stove
                        fbox(x + l / 2 - 0.3, y + w / 2 + (l > 16 ? 4.2 : -0.3), FLOOR + 3.2, 0.6, 0.6, 5); }
    }
    if (kind == 1) paint("doors") {                                     // agent / ticket office
        fbox(x + l / 2 - 2.5, y + w - 2.6, FLOOR, 5, 2.4, 2.6);          // agent's desk at the track-side bay
        fbox(x + l / 2 - 1.5, y + w - 5, FLOOR, 1.5, 1.5, 1.6);          // chair
        fbox(x + 0.2, y + w / 2 - 4, FLOOR, 2.2, 6, 3.4);                // ticket counter at the waiting room
        fbox(x + l - 3, y + 0.2, FLOOR, 2.5, 1.2, 6.5);                  // ticket case / pigeonholes
        paint("trim") fbox(x + l - 3, y + w / 2, FLOOR, 2.2, 2.2, 3.2);  // safe
    }
    if (kind == 2 || kind == 3) {                                       // baggage / freight
        paint("trim") fbox(x + 1.5, y + w / 2 - 2.5, FLOOR, 4, 5, 0.3);  // platform scale
        paint("trim") fbox(x + 1.5, y + w / 2 - 2.5, FLOOR, 0.4, 0.4, 4.5);
        paint("doors") for (i = [0 : max(0, floor((l - 8) / 4))]) fbox(x + 7 + i * 4, y + 0.6 + (i % 2) * 1.5, FLOOR, 3, 2.5, 2 + (i % 3) * 0.8);
        if (kind == 2) paint("doors") { fbox(x + l / 2 - 1.5, y + w - 4.5, FLOOR + 1, 7, 3, 0.4);    // baggage cart
                                        fbox(x + l / 2 - 1.5, y + w - 4.5, FLOOR, 0.4, 3, 1); }
    }
    if (kind == 5) paint("doors") {                                     // agent's living quarters
        fbox(x + 2, y + 2, FLOOR, 4, 3, 2.5); fbox(x + l - 7, y + w - 5, FLOOR, 6.5, 4.5, 2);
    }
}
