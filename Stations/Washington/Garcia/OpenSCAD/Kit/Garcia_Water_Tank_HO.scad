// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Garcia_Water_Tank.scad
//  MILWAUKEE ROAD - GARCIA, WASH. WOODEN WATER TANK (about 1910, gone)
//  The tank stood just past the Garcia depot on the same side of the main line, close to the
//  track, with its spout toward the rails (PNR / Cascade Rail Foundation Ainsworth photo
//  WWAMP1973, 1914). It watered steam engines climbing the west slope before electrification
//  (1919-20) and was probably taken down after it. Rib Side Works, 24 Dec 2026.
//
//  KNOWN (1914 photo): round wood-stave tub with many iron hoops, low conical roof (snow-covered),
//  heavy timber tower on posts with girts and braces, raised spout on the track side with its
//  counterweight rope, ladder up the tower and the tub, a tall white level-gauge board up the
//  track face of the tub. The tub is about 1.5 times as wide as it is deep (photo proportion).
//  TYPICAL (no Garcia drawing): the shape is the RSW South Cle Elum 1910 tank (same railroad,
//  same years; its 12-post octagon tower and 24 ft x 16 ft tub were sized from the surviving NRHP
//  foundation there). The pads and valve pit keep the South Cle Elum layout (TYPICAL); Garcia adds the
//  level-gauge board.
//  ESTIMATE: every size, the colour (Milwaukee mineral red, unconfirmed), the distance from the
//  depot (the model scene puts the tank centre 30 ft past the far end of the depot).
//
//  Uses the shared builder ../../../_common/rsw_depot.scad for ft() and paint().
//  x along the track, y = 0 at the tank centre, the track centre at y = +TRACK_Y (spout side).
//  z = 0 is grade.   SCALE: 29 = G, 48 = O, 87 = HO.
//  PART = "all" (the whole tank in place) or a print piece:
//    "piers"  - the 12 concrete pads and the valve pit on a thin base plate
//    "tower"  - posts, caps, girts, braces, joists and frost box (stands on the pads)
//    "tank"   - the tub with hoops (upright, open top hidden by the roof)
//    "roof"   - the conical roof, printed upside down needs no supports
//    "details" - spout, pulley bracket, counterweight rope, the two ladders and the gauge board, in place
//  HALF = 1 or 2 cuts "piers", "tower", "tank" or "roof" in two along x = 0 (O on a small bed);
//  HALF = 3, 4, 5, 6 cuts them in quarters (G: even the halves are 260-280 mm long).
//  "details" prints in place (spout, ladders, gauge board stand up): stand it on the bed with supports in O and G,
//  or make those parts from brass wire, strip and an etched ladder (best in HO).
// =====================================================================
SCALE   = 87;
// colours (set before the include: OpenSCAD evaluates PAINTS where the builder first sets it)
// for this tank (paint names are its own; the render script knows them)
COL_TANK   = "#7A3B2A";   // staves, mineral red (estimate)
COL_TIMBER = "#6A3A2A";   // tower timbers, same red a shade darker (estimate)
COL_IRON   = "#2B2B2B";   // hoops, rods, spout, ladder
// ---- rsw_depot.scad (inlined so this kit file stands alone) ----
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
WALL = 0.75;        // wall thickness (ft) when DEPOT_INTERIOR
WAIN  = 4;      // wainscot / belt height above the floor

// ---- roofs -----------------------------------------------------------
// solid roof shell: hull of the eave outline and the ridge
module roof_solid(x0, l, y0, w, eave, rise, kind, t = 0.6) {
    run = (kind == 2 ? l : w) / 2;
    ridge = eave + rise * run;
    if (kind == 4) fbox(x0, y0, eave, l, w, t * 1.5);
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
module roof(x0, l, y0, w, plate, rise, kind, ov) {
  if (kind != 5) {
    // eave line sits ov*rise below the plate; kind 3 adds a flatter kick
    eave = plate - (kind == 4 ? 0 : ov * rise);
    paint("roof") {
        if (kind == 3) {      // bell-cast hip: a flatter skirt over the eaves, then the steep roof (one closed shape since 22 Dec 2026)
            L = l + 2 * ov; W = w + 2 * ov; run = min(L, W) / 2; X = x0 - ov; Y = y0 - ov;
            ridge = eave + ov * rise * 0.45 + rise * 1.25 * run;              // same eave and ridge heights as before
            q = min(ov + 1, run * 0.6); zq = eave + 0.78 * (ridge - eave) * q / run;   // where the flare ends
            hull() { fbox(X, Y, eave, L, W, 0.4); fbox(X + q, Y + q, zq, L - 2 * q, W - 2 * q, 0.6); }
            hull() { fbox(X + q, Y + q, zq, L - 2 * q, W - 2 * q, 0.6);
                     fbox(X + run - 0.05, Y + run - 0.05, ridge, max(L - 2 * run, 0.1), max(W - 2 * run, 0.1), 0.6); }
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

// eave bracket drawn outward along +y from the wall line, hanging from the soffit
module bracket(d, h) rotate([90, 0, 90])
    linear_extrude(ft(0.3), center = true) polygon([[0, 0], [0, ft(h + 0.05)], [ft(d), ft(h + 0.05)], [ft(d), ft(h - 0.3)], [ft(0.35), ft(0.2)]]);

// ---- the building blocks -------------------------------------------------
module block(b, open = []) {        // open = [[x, side, half width, top], ...] places behind a bay, where the belt is cut away
    x0 = b[0]; l = b[1]; y0 = b[2]; w = b[3]; plate = b[4]; rise = b[5]; kind = b[6]; ov = b[7]; sid = b[8];
    if (!DEPOT_INTERIOR) wall_paint(sid) fbox(x0, y0, 0.5, l, w, plate - 0.5);
    if (sid == 0) paint("trim") {                                   // belt course, water table, corner boards
        // rings round the walls (16 Dec 2026: were solid slabs, which floored over every interior)
        for (z = [[FLOOR + WAIN - 0.2, 0.35], [0.5, 0.4]]) difference() {
            fbox(x0 - 0.15, y0 - 0.15, z[0], l + 0.3, w + 0.3, z[1]);
            fbox(x0 + 0.1, y0 + 0.1, z[0] - 0.1, l - 0.2, w - 0.2, z[1] + 0.2);
            for (o = open) if (z[0] > FLOOR) fbox(o[0] - o[2], o[1] == 1 ? y0 + w - 0.5 : y0 - 0.5, FLOOR, 2 * o[2], 1, o[3] - FLOOR); }
        for (x = [x0 - 0.25, x0 + l - 0.15], y = [y0 - 0.25, y0 + w - 0.15]) fbox(x, y, 0.5, 0.4, 0.4, plate - 0.5);
    }
    // brackets under wide eaves, hung from the underside of the boxed eave (soffit). Until 27 Nov 2026
    // they were drawn up to the wall plate, which on a steep roof came up through the shingles (Sparta).
    if (DEPOT_BRACKETS && sid == 0 && ov >= 2 && kind != 5) paint("trim") {
        soffit = plate - (kind == 4 ? 0 : ov * rise) - 0.6;
        d = ov * 0.8;  h = 1.6;                                      // reach and drop
        if (kind != 2) for (x = [x0 + 2 : 6 : x0 + l - 1], s = [0, 1])          // eaves along the track
            translate([ft(x), s ? ft(y0 + w) : ft(y0), ft(soffit - h)]) rotate([0, 0, s ? 0 : 180]) bracket(d, h);
        if (kind != 1) for (y = [y0 + 2 : 6 : y0 + w - 1], s = [0, 1])          // eaves on the ends (hip, cross gable, flat)
            translate([s ? ft(x0 + l) : ft(x0), ft(y), ft(soffit - h)]) rotate([0, 0, s ? -90 : 90]) bracket(d, h);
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
module door(w, h, type) {
    translate([-ft(w) / 2, ft(FLOOR), 0]) {
        paint("doors") cube([ft(w), ft(h), ft(0.15)]);
        paint("trim") {
            for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + (type == 2 ? 0 : 1.4)), ft(0.25)]);
            translate([-ft(0.35), ft(h + (type == 2 ? 0 : 1.3)), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.3)]);
            if (type == 1) translate([ft(w) / 2 - ft(0.07), 0, 0]) cube([ft(0.14), ft(h), ft(0.25)]);
            if (type == 2) for (k = [0, 1]) hull() { translate([k ? ft(w - 0.3) : 0, 0, ft(0.15)]) cube([ft(0.3), ft(0.3), ft(0.06)]);
                                                        translate([k ? 0 : ft(w - 0.3), ft(h - 0.3), ft(0.15)]) cube([ft(0.3), ft(0.3), ft(0.06)]); }
        }
        if (type != 2) paint("glass") translate([0, ft(h + 0.2), 0]) cube([ft(w), ft(1), ft(0.08)]);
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
        [o[0], o[1], o[2] / 2 - 0.6, bay_top(blocks[i], blocks[i][4])]]);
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
    for (o = doors) if (!in_bay(o, FLOOR, bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) door(o[2], o[3], o[4]);
    for (o = bays)  let (K = blocks[o[4] == undef ? main : o[4]]) bay(K, o[0], o[1], o[2], o[3], K[4], K[8]);
    for (c = chims) paint("chimney") { fbox(c[0] - 0.8, c[1] - 0.8, 4, 1.6, 1.6, c[2] - 4); fbox(c[0] - 1, c[1] - 1, c[2] - 0.5, 2, 2, 0.5); }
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
// ---- end rsw_depot.scad ----

PART = "all";
HALF = 0;

PAINTS = [["tank", COL_TANK], ["timber", COL_TIMBER], ["iron", COL_IRON], ["roof", COL_ROOF],
          ["foundation", COL_FOUND], ["gauge", "#ECEAE2"]];

$fn = 96;                 // about one facet per stave
IN = 1 / 12;
// smallest printable size, mm -> ft at this scale
function minft(mm) = mm * SCALE / 304.8;
function th(real_ft, mm) = max(real_ft, minft(mm));

// ---------- foundation (typical, as South Cle Elum) ----------
PIER     = 17 * IN;                       // 1 ft 5 in square top
PIER_H   = 1.5;                           // above grade (estimate)
OUT_C    = (7 + 8 * IN) + PIER;           // 9.08 ft on centres
R_OUT    = OUT_C / (2 * sin(22.5));       // 11.87 ft to pier centres
PIT_W    = 17.5 * IN;                     // pit wall
PIT_X    = (48.5 * IN) + 2 * PIT_W;       // 6.96 ft E-W outside
PIT_Y    = (34.5 * IN) + 2 * PIT_W;       // 5.79 ft N-S outside
IN_X     = (70 * IN) / 2 + PIER / 2;      // inner pier centres, E-W (5 ft 10 in clear)
IN_Y     = (53 * IN) / 2 + PIER / 2;      //                  N-S (4 ft 5 in clear)

// ---------- tower and tank (estimates) ----------
POST     = 1.0;                           // 12 x 12
POST_TOP = 14.0;
R_TOP    = 10.6;                          // outer posts lean in to here
CAP      = 1.0;                           // 12 x 12 caps
JOIST    = 1.25;                          // 3 x 12 deck plus 4 x 6 joists
DECK     = POST_TOP + CAP + JOIST;        // 16.25: underside of the tub
CHIME    = 0.5;
TANK_D   = 16.0;                          // inside depth
STAVE    = th(3 * IN, 1.2);
R_IN_T   = 12.0;                          // inside radius at the top
BATTER   = 0.5 * IN / 12 * TANK_D;        // the tub is wider at the bottom
TOP_Z    = DECK + CHIME + TANK_D;         // 32.75
ROOF_OV  = 1.0;
ROOF_R   = 3.25;                          // 1/4 pitch: rise over 13 ft
TRACK_Y  = 21.0;          // spout reach; the Garcia photo shows the tub close to the rails

function outer_xy(i, r) = [r * cos(i * 45), r * sin(i * 45)];
INNER = [[IN_X, IN_Y], [-IN_X, IN_Y], [-IN_X, -IN_Y], [IN_X, -IN_Y]];

module at(p, z = 0) translate([ft(p[0]), ft(p[1]), ft(z)]) children();
// a timber of section w x d (ft) from point a to point b (ft, 3D)
// e: run each end this far past its point (ft), so members meeting at a joint overlap
// instead of sharing a vertex (keeps the STL watertight)
module stick(a, b, w, d, e = 0) {
    v = b - a; L = norm(v);
    translate(a * 304.8 / SCALE)
        rotate([0, acos(v[2] / L), atan2(v[1], v[0])])
            translate([-ft(w) / 2, -ft(d) / 2, -ft(e)]) cube([ft(w), ft(d), ft(L + 2 * e)]);
}
module rod(a, b, d) {
    v = b - a; L = norm(v);
    translate(a * 304.8 / SCALE) rotate([0, acos(v[2] / L), atan2(v[1], v[0])])
        cylinder(d = ft(d), h = ft(L), $fn = 8);
}

// ---------------- foundation ----------------
module piers() paint("foundation") {
    for (i = [0:7]) at(outer_xy(i, R_OUT))
        hull() {
            translate([-ft(PIER / 2 + 0.25), -ft(PIER / 2 + 0.25), -ft(0.3)])
                cube([ft(PIER + 0.5), ft(PIER + 0.5), ft(0.3)]);
            translate([-ft(PIER / 2), -ft(PIER / 2), 0]) cube([ft(PIER), ft(PIER), ft(PIER_H)]);
        }
    for (p = INNER) at(p) translate([-ft(PIER / 2), -ft(PIER / 2), -ft(0.3)])
        cube([ft(PIER), ft(PIER), ft(PIER_H + 0.3)]);
    // valve pit: four walls with pipe notches in the tops
    difference() {
        translate([-ft(PIT_X / 2), -ft(PIT_Y / 2), -ft(0.3)]) cube([ft(PIT_X), ft(PIT_Y), ft(1.3)]);
        translate([-ft(PIT_X / 2 - PIT_W), -ft(PIT_Y / 2 - PIT_W), 0])
            cube([ft(PIT_X - 2 * PIT_W), ft(PIT_Y - 2 * PIT_W), ft(2)]);
        for (s = [-1, 1]) {
            translate([-ft(0.5), s * ft(PIT_Y / 2) - ft(1), ft(0.6)]) cube([ft(1), ft(2), ft(1)]);
            translate([s * ft(PIT_X / 2) - ft(1), -ft(0.5), ft(0.6)]) cube([ft(2), ft(1), ft(1)]);
        }
    }
}

// ---------------- tower ----------------
module tower() paint("timber") {
    // outer posts, battered
    for (i = [0:7]) {
        b = outer_xy(i, R_OUT); t = outer_xy(i, R_TOP);
        hull() {
            at(b, PIER_H) translate([-ft(POST / 2), -ft(POST / 2), 0]) cube([ft(POST), ft(POST), ft(0.01)]);
            at(t, POST_TOP) translate([-ft(POST / 2), -ft(POST / 2), -ft(0.01)]) cube([ft(POST), ft(POST), ft(0.01)]);
        }
    }
    // inner posts, plumb
    for (p = INNER) at(p, PIER_H) translate([-ft(POST / 2), -ft(POST / 2), 0])
        cube([ft(POST), ft(POST), ft(POST_TOP - PIER_H)]);
    // caps: octagon ring over the outer posts, two cross caps over the inner posts
    for (i = [0:7]) {
        a = outer_xy(i, R_TOP); b = outer_xy(i + 1, R_TOP);
        stick([a[0], a[1], POST_TOP + CAP / 2], [b[0], b[1], POST_TOP + CAP / 2], CAP, CAP, 0.3);
    }
    for (s = [-1, 1]) translate([0, s * ft(IN_Y), ft(POST_TOP)])
        translate([-ft(R_TOP + 0.6), -ft(CAP / 2), 0]) cube([ft(2 * R_TOP + 1.2), ft(CAP), ft(CAP)]);
    // deck: joists across, then the octagonal deck plank under the tub
    for (y = [-R_TOP : 1.6 : R_TOP]) {
        hw = sqrt(max(0, (R_TOP + 0.9) * (R_TOP + 0.9) - y * y));
        translate([-ft(hw), ft(y) - ft(0.25), ft(POST_TOP + CAP)]) cube([ft(2 * hw), ft(0.5), ft(JOIST - 0.25)]);
    }
    translate([0, 0, ft(DECK - 0.25)]) rotate(22.5) cylinder(r = ft(R_IN_T + 1.4), h = ft(0.25), $fn = 8);
    // girts at mid height between adjacent outer posts, plus X-braces in both panels
    ZG = (PIER_H + POST_TOP) / 2;
    fr = (ZG - PIER_H) / (POST_TOP - PIER_H);
    RG = R_OUT + (R_TOP - R_OUT) * fr;
    for (i = [0:7]) {
        a = outer_xy(i, RG); b = outer_xy(i + 1, RG);
        stick([a[0], a[1], ZG], [b[0], b[1], ZG], th(0.5, 1.0), th(0.67, 1.0), 0.13);
        for (z = [[PIER_H + 0.6, ZG - 0.37], [ZG + 0.41, POST_TOP - 0.23]]) {
            r0 = R_OUT + (R_TOP - R_OUT) * (z[0] - PIER_H) / (POST_TOP - PIER_H);
            r1 = R_OUT + (R_TOP - R_OUT) * (z[1] - PIER_H) / (POST_TOP - PIER_H);
            p0 = outer_xy(i, r0); p1 = outer_xy(i + 1, r1); q0 = outer_xy(i + 1, r0); q1 = outer_xy(i, r1);
            stick([p0[0], p0[1], z[0]], [p1[0], p1[1], z[1]], th(0.33, 0.8), th(0.5, 0.8), 0.07);
            stick([q0[0], q0[1], z[0]] + [0, 0, 0.05], [q1[0], q1[1], z[1]] - [0, 0, 0.03], th(0.33, 0.8), th(0.5, 0.8), 0.11);
        }
        // radial girt from each diagonal outer post to the inner post on the same line
        if (i % 2 == 1) {
            p = INNER[(i - 1) / 2]; o = outer_xy(i, RG);
            stick([o[0], o[1], ZG + 0.03], [p[0], p[1], ZG + 0.03], th(0.5, 1.0), th(0.67, 1.0), 0.17);
        }
    }
    // frost box: boarded casing over the riser, from the valve pit up to the deck
    difference() {
        translate([-ft(2), -ft(2), ft(1.0)]) cube([ft(4), ft(4), ft(POST_TOP + CAP - 1.0)]);
        translate([-ft(2) + 1.6, -ft(2) + 1.6, ft(1.0) - 1]) cube([ft(4) - 3.2, ft(4) - 3.2, ft(POST_TOP + CAP - 1.0) - 1]);
    }
}

// ---------------- tank ----------------
HOOPS = [0.6, 1.6, 2.7, 3.9, 5.2, 6.6, 8.1, 9.6, 11.2, 12.8, 14.4, 15.9];  // above the floor
module tub_solid(grow = 0)
    translate([0, 0, ft(DECK)])
        cylinder(r1 = ft(R_IN_T + STAVE + BATTER + grow), r2 = ft(R_IN_T + STAVE + grow), h = ft(CHIME + TANK_D));
function r_at(zf) = R_IN_T + STAVE + BATTER * (1 - (zf + CHIME) / (CHIME + TANK_D));
module tank() {
    paint("tank") difference() {
        tub_solid();
        // hollow above the floor (2 mm walls at least)
        translate([0, 0, ft(DECK + CHIME + th(0.25, 2.0))])
                cylinder(r1 = ft(R_IN_T + STAVE + BATTER - th(STAVE, 2.0)), r2 = ft(R_IN_T + STAVE - th(STAVE, 2.0)),
                         h = ft(TANK_D));
        // chime: the staves stand proud below the floor
        translate([0, 0, ft(DECK - 0.01)]) cylinder(r = ft(R_IN_T + BATTER - 0.4), h = ft(CHIME) + 0.01);
    }
    paint("iron") for (h = HOOPS) {
        hz = th(0.25, 0.6); hp = th(0.06, 0.25);
        translate([0, 0, ft(DECK + CHIME + h - 0.12)]) difference() {
            cylinder(r = ft(r_at(h) + hp), h = ft(hz));
            translate([0, 0, -1]) cylinder(r = ft(r_at(h) - 0.1), h = ft(hz) + 2);
        }
    }
}

// ---------------- roof ----------------
module roof() paint("roof") {
    R = R_IN_T + STAVE + ROOF_OV;
    t = th(1.5 * IN, 1.2);
    translate([0, 0, ft(TOP_Z)]) {
        difference() {
            cylinder(r1 = ft(R), r2 = ft(0.4), h = ft(ROOF_R));
            translate([0, 0, -ft(t)]) cylinder(r1 = ft(R), r2 = ft(0.4), h = ft(ROOF_R));
        }
        // fascia ring
        difference() {
            translate([0, 0, -ft(0.5)]) cylinder(r = ft(R), h = ft(0.5));
            translate([0, 0, -ft(1)]) cylinder(r = ft(R - th(0.12, 1.0)), h = ft(2));
        }
        // finial / vent
        cylinder(r = ft(0.5), h = ft(ROOF_R + 1.0), $fn = 16);
        translate([0, 0, ft(ROOF_R + 1.0)]) sphere(r = ft(0.5), $fn = 16);
        // roof hatch on the ladder side (-x)
        rotate(180) translate([ft(R * 0.55), 0, ft(ROOF_R * 0.45)])
            rotate([0, atan(ROOF_R / R), 0]) translate([-ft(1.25), -ft(1.25), -ft(0.1)])
                cube([ft(2.5), ft(2.5), ft(th(0.4, 0.8))]);
    }
}

// ---------------- spout and ladder ----------------
SP_Z = DECK + CHIME + 0.8;           // outlet on the side of the tub
module spout() paint("iron") {
    r0 = r_at(0.8);
    // outlet box on the tub
    translate([0, ft(r0 - 0.2), ft(SP_Z - 0.9)]) translate([-ft(0.9), 0, 0]) cube([ft(1.8), ft(1.0), ft(1.8)]);
    // spout, raised (stowed), 10 ft long, 14 in pipe
    translate([0, ft(r0 + 0.7), ft(SP_Z)]) rotate([50, 0, 0]) {
        rotate([-90, 0, 0]) cylinder(d = ft(14 * IN), h = ft(10), $fn = 16);
        translate([0, ft(10), 0]) rotate([-90, 0, 0]) cylinder(d1 = ft(14 * IN), d2 = ft(18 * IN), h = ft(1.2), $fn = 16);
    }
    // pulley bracket at the top of the tub and the counterweight rope
    pb = r_at(15.5);
    translate([-ft(0.2), ft(pb - 0.1), ft(TOP_Z - 0.7)]) cube([ft(0.4), ft(1.6), ft(0.5)]);
    rod([0, pb + 1.3, TOP_Z - 0.7], [0, r0 + 0.7 + 10 * cos(50) - 0.1, SP_Z + 10 * sin(50)], th(0.08, 0.6));
    rod([0, pb + 1.3, TOP_Z - 0.7], [0, pb + 1.3, 6.0], th(0.08, 0.6));
    translate([0, ft(pb + 1.3), ft(5.0)]) cylinder(d = ft(1.0), h = ft(1.0), $fn = 12);
    // ladder: deck to the roof edge on the -x side, then from the ground to the deck
    lr = th(2 * IN, 0.6); rung = th(1 * IN, 0.5);
    for (s = [-1, 1]) {
        rod([-(r_at(-CHIME) + 0.7), s * 0.75, DECK], [-(R_IN_T + STAVE + 0.7), s * 0.75, TOP_Z + 0.6], lr);
        rod([-(R_OUT + 1.2), s * 0.75, 0], [-(R_TOP + 1.3), s * 0.75, DECK], lr);
    }
    for (z = [DECK + 1 : 1 : TOP_Z]) {
        x = -(r_at(z - DECK - CHIME) + 0.7);
        rod([x, -0.75, z], [x, 0.75, z] + [0.001, 0, 0], rung);
    }
    for (z = [1 : 1 : DECK - 0.5]) {
        x = -(R_OUT + 1.2 + (R_TOP + 1.3 - R_OUT - 1.2) * z / DECK);
        rod([x, -0.75, z], [x, 0.75, z] + [0.001, 0, 0], rung);
    }
}

// level-gauge board: tall white board up the track face of the tub, 35 degrees round from the spout,
// with a black target that rides on the float rope (1914 photo)
module gauge() {
    a = 35;  r = r_at(8) + 0.25;
    rotate(90 - a) translate([ft(r), 0, 0]) {
        paint("gauge") translate([0, -ft(0.6), ft(DECK + CHIME + 0.3)]) cube([ft(th(0.15, 0.6)), ft(1.2), ft(TANK_D + 0.5)]);
        paint("iron") translate([ft(0.12), -ft(0.4), ft(DECK + CHIME + 9)]) cube([ft(th(0.12, 0.5)), ft(0.8), ft(0.8)]);
    }
}
module tank_all() { piers(); tower(); tank(); roof(); spout(); gauge(); }

// n = 1 or 2: half on either side of x = 0; n = 3 to 6: quarter (G scale: the halves are still too long for a
// 250 mm bed, 24 Dec 2026). Quarters 3, 4, 5, 6 go round from +x +y.
module half(n) {
    if (n == 0) children();
    else if (n <= 2) intersection() {
        children();
        translate([n == 1 ? 0 : -ft(100), -ft(100), -ft(10)]) cube([ft(100), ft(200), ft(100)]);
    }
    else intersection() {
        children();
        rotate((n - 3) * 90) translate([0, 0, -ft(10)]) cube([ft(100), ft(100), ft(100)]);
    }
}

if (PART == "all") tank_all();
else if (PART == "piers") half(HALF) { piers(); paint("foundation") translate([0, 0, -ft(0.3) - 1]) rotate(22.5) cylinder(r = ft(R_OUT + 1.1), h = 1, $fn = 8); }
else if (PART == "tower") half(HALF) translate([0, 0, -ft(PIER_H)]) tower();
else if (PART == "tank")  half(HALF) translate([0, 0, -ft(DECK)]) tank();
else if (PART == "roof")  half(HALF) translate([0, 0, ft(TOP_Z + ROOF_R + 1.5)]) mirror([0, 0, 1]) roof();
else if (PART == "details") { spout(); gauge(); }
