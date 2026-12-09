// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Boylston_Depot.scad
// =====================================================================
//  MILWAUKEE ROAD - BOYLSTON, WASH. DEPOT (C.M.&P.S. 1909, gone by 1979)
//  Small one-storey wood depot at the summit of the Saddle Mountains (Boylston Hill), just west
//  of Boylston (Johnson Creek) tunnel No. 45, Kittitas County. Coast Division, electrified
//  Othello - Tacoma (catenary shows in the 1961 and 1966 photos).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN (photos only - no drawing found: MPL has nothing filed under Boylston)
//   - PNR Archive WWA-0372 (Ainsworth coll., May 1961, from the Olympian Hiawatha, looking east):
//     gable end with a BOYLSTON board between the window heads and the plate, two tall two-over-two
//     windows in the end wall, shingled gable, plain rakes, two brick chimneys near the ridge,
//     a squared bay at the track-side corner, catenary on the track side.
//   - milwelectric.org (Pat Chester, 13 Jan 1966, looking west from a train): the other gable end
//     (also lettered BOYLSTON), lap siding to the plate, knee brackets under the eaves, a squared
//     operator's bay with corner posts and tall narrow side windows at the WEST end of the track
//     side, the track-side door just east of the bay, fenced yard round the east end (agent lived
//     here), a small gable shed beyond the depot.
//   - Depot gone by Sep 1979 (Leachman photo: "trees mark the former location"). The two trees
//     at the site burned in 2014. Google Earth 13 Sep 2023 shows only the grade and the siding bed.
//  ESTIMATE (scaled from the two photos, taking the end wall as 24 ft - CHECK)
//   - Body 24 x 40 ft, floor 1.5 ft above grade, wall plate 12 ft above the floor, roof 7 in 12,
//     eaves 3 ft, rakes 2.5 ft; window 2.7 x 6.2 ft (4 lights); every opening place (+-2 ft);
//     bay 8 x 3 ft; chimney places; the cinder platform; the length (40 ft) is the weakest number.
//   - ERA 1 = Milwaukee standard light gray / dark gray trim (Tom's default for depots, 24 Nov 2026).
//     ERA 2 = as photographed 1961-66: cream body with white trim (colour read off one faded slide).
//
//  x along the track, x = 0 WEST end (bay end), y = 0 town (south) side, track (north) side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_west", "end_east", "bay", "floor", "roof" (print 2),
//    "chimneys", "brackets", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
NAME    = "BOYLSTON";
COL_SHING  = ERA == 2 ? "#D9D2BC" : "#B2B2AB";   // gable shingles (set before the include)
COL_SKIRT  = ERA == 2 ? "#CFC8B2" : "#55585A";   // vertical-board skirt below the floor line
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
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
COL_GLASS = "#3F5866";
COL_DOOR  = "#4A2E1C";
COL_FOUND = "#A8A398";
COL_PLAT  = "#8E8A84";
COL_SASH  = COL_TRIM;    // window sash and frames (set per depot when photos show a different colour)
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

function ft(v) = v * 304.8 / SCALE;
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

FLOOR = 1.5;    // floor above grade (ft) unless a station sets it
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
        if (kind == 3) {
            roof_solid(x0 - ov, l + 2 * ov, y0 - ov, w + 2 * ov, eave + ov * rise * 0.45, rise * 1.25, 0);
            hull() { fbox(x0 - ov, y0 - ov, eave, l + 2 * ov, w + 2 * ov, 0.4);
                     fbox(x0 - ov * 0.4, y0 - ov * 0.4, eave + ov * rise * 0.6, l + ov * 0.8, w + ov * 0.8, 0.4); }
        } else if (kind == 1) roof_solid(x0 - 1, l + 2, y0 - ov, w + 2 * ov, eave, rise, 1);
        else if (kind == 2) roof_solid(x0 - ov, l + 2 * ov, y0 - 1, w + 2, eave, rise, 2);
        else roof_solid(x0 - ov, l + 2 * ov, y0 - ov, w + 2 * ov, eave, rise, kind);
    }
    // boxed eave (fascia and soffit) along the eave sides only; on a gable roof the gable ends
    // stay open to the rake (27 Nov 2026 - it used to run round the gable ends as a shelf)
    if (kind == 1) paint("trim") for (s = [0, 1]) fbox(x0 - 1, s ? y0 + w - 0.3 : y0 - ov, eave - 0.6, l + 2, ov + 0.3, 0.6);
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
module block(b) {
    x0 = b[0]; l = b[1]; y0 = b[2]; w = b[3]; plate = b[4]; rise = b[5]; kind = b[6]; ov = b[7]; sid = b[8];
    wall_paint(sid) fbox(x0, y0, 0.5, l, w, plate - 0.5);
    if (sid == 0) paint("trim") {                                   // belt course, water table, corner boards
        fbox(x0 - 0.15, y0 - 0.15, FLOOR + WAIN - 0.2, l + 0.3, w + 0.3, 0.35);
        fbox(x0 - 0.15, y0 - 0.15, 0.5, l + 0.3, w + 0.3, 0.4);
        for (x = [x0 - 0.25, x0 + l - 0.15], y = [y0 - 0.25, y0 + w - 0.15]) fbox(x, y, 0.5, 0.4, 0.4, plate - 0.5);
    }
    // brackets under wide eaves, hung from the underside of the boxed eave (soffit). Until 27 Nov 2026
    // they were drawn up to the wall plate, which on a steep roof came up through the shingles (Sparta).
    if (sid == 0 && ov >= 2 && kind != 5) paint("trim") {
        soffit = plate - (kind == 4 ? 0 : ov * rise) - 0.6;
        d = ov * 0.8;  h = 1.6;                                      // reach and drop
        if (kind != 2) for (x = [x0 + 2 : 6 : x0 + l - 1], s = [0, 1])          // eaves along the track
            translate([ft(x), s ? ft(y0 + w) : ft(y0), ft(soffit - h)]) rotate([0, 0, s ? 0 : 180]) bracket(d, h);
        if (kind != 1) for (y = [y0 + 2 : 6 : y0 + w - 1], s = [0, 1])          // eaves on the ends (hip, cross gable, flat)
            translate([s ? ft(x0 + l) : ft(x0), ft(y), ft(soffit - h)]) rotate([0, 0, s ? -90 : 90]) bracket(d, h);
    }
    paint("foundation") fbox(x0, y0, 0, l, w, 0.5);
    roof(x0, l, y0, w, plate, rise, kind, ov);
    gable_ends(x0, l, y0, w, plate, rise, kind, sid);
}
module pavilion(p) {
    x0 = p[0]; l = p[1]; y0 = p[2]; w = p[3]; plate = p[4]; nx = p[8]; ny = p[9];
    paint("trim") for (i = [0 : nx - 1], j = [0 : ny - 1])
        fbox(x0 + 0.3 + i * (l - 1.6) / max(nx - 1, 1), y0 + 0.3 + j * (w - 1.6) / max(ny - 1, 1), 0, 1, 1, plate);
    paint("trim") { fbox(x0, y0, plate - 1, l, 0.8, 1); fbox(x0, y0 + w - 0.8, plate - 1, l, 0.8, 1); }
    roof(x0, l, y0, w, plate, p[5], p[6], p[7]);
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
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];
    s = side == 1 ? 1 : -1;
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.7, s * d], [-w / 2 + d * 0.7, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(plate - 0.8)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    paint("glass") translate([ft(x), ft(yb + s * d) + s * 0.02, 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(w - 2 * d * 0.7) / 2 + ft(0.3), ft(FLOOR + 2.8), 0]) cube([ft(w - 2 * d * 0.7 - 0.6), ft(5.5), ft(0.08)]);
}

// ---- the whole depot -------------------------------------------------------
module depot(blocks, pavs = [], wins = [], doors = [], bays = [], chims = [], plat = 0, main = 0) {
    B = blocks[main];
    for (b = blocks) block(b);
    for (p = pavs) pavilion(p);
    for (o = wins)  on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = doors) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) door(o[2], o[3], o[4]);
    for (o = bays)  let (K = blocks[o[4] == undef ? main : o[4]]) bay(K, o[0], o[1], o[2], o[3], K[4], K[8]);
    for (c = chims) paint("chimney") { fbox(c[0] - 0.8, c[1] - 0.8, 4, 1.6, 1.6, c[2] - 4); fbox(c[0] - 1, c[1] - 1, c[2] - 0.5, 2, 2, 0.5); }
    if (plat != 0) paint("platform") fbox(plat[0], B[2] + B[3], 0, plat[1], plat[2], plat[3]);
}

// ---- end rsw_depot.scad ----

COL_BODY   = ERA == 2 ? "#E2DBC4" : "#BDBDB6";
COL_TRIM   = ERA == 2 ? "#F1EEE6" : "#55585A";
COL_SASH   = COL_TRIM;
COL_ROOF   = "#4B4946";
COL_DOOR   = ERA == 2 ? "#6B5A48" : "#55585A";
COL_PLAT   = "#5E5A55";          // cinders
PAINTS = [["walls", COL_BODY], ["shingles", COL_SHING], ["skirt", COL_SKIRT], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 40;  W = 24;  TW = 0.5;            // outside length, width, wall thickness (ESTIMATE)
FLOOR = 1.5;                           // floor above grade (ESTIMATE)
PLATE = FLOOR + 12;                    // wall plate above grade (ESTIMATE)
R = 7 / 12;  A = atan(R);  T = 0.45;  RT = T / cos(A);
OV = 3;  RAKE = 2.5;
RIDGE = PLATE + RT + R * W / 2;
BAYX = [3, 11];  BAYD = 3;             // squared operator's bay, track side, west end
CHIMS = [[14, 13], [27, 13]];
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)

WS = FLOOR + 2.6;  WH = 6.2;  WW = 2.7;      // window sill above grade, glass height, width
// openings: [x, side, w, h, sill]   side 0 town, 1 track, 2 west end (x = y), 3 east end
WINS = [
    [22, 1, WW, WH, WS], [31, 1, WW, WH, WS],
    [6, 0, WW, WH, WS], [15, 0, WW, WH, WS], [33, 0, WW, WH, WS],
    [7, 2, WW, WH, WS], [17, 2, WW, WH, WS],
    [7, 3, WW, WH, WS], [17, 3, WW, WH, WS]];
// doors: [x, side, w, h, type]  type 0 passenger with transom
DOORS = [[13.6, 1, 3, 7, 0], [25, 0, 3, 7, 0], [37.5, 1, 3, 7, 0]];

module FT() scale(304.8 / SCALE) children();
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];

// ---- wall slabs: lap siding, vertical-board skirt below the floor, shingled gable -------------
module siding(len, top_at) {
    for (v = [FLOOR + 0.45 : 0.45 : PLATE - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);   // 5-1/2 in lap
    for (u = [0.5 : 0.5 : len - 0.2]) translate([u, 0.5, -0.01]) cube([0.05, FLOOR - 0.5, GROOVE]);           // skirt boards
    for (v = [PLATE + 0.45 : 0.42 : top_at - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.06, GROOVE * 1.4]);   // gable shingles
}
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) difference() {
    linear_extrude(TW) wall_shape(len, gable);
    siding(len, gable ? PLATE + R * len / 2 : PLATE);
}
module wall_painted(len, gable) {
    paint("skirt")    intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, FLOOR, 3]); }
    paint("walls")    intersection() { wall_slab(len, gable); translate([-1, FLOOR, -1]) cube([len + 2, PLATE - FLOOR, 3]); }
    paint("shingles") intersection() { wall_slab(len, gable); translate([-1, PLATE, -1]) cube([len + 2, 40, 3]); }
    paint("trim") {
        translate([-0.1, FLOOR - 0.1, -0.15]) cube([len + 0.2, 0.45, 0.15]);              // water table at the floor line
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, PLATE - 0.5, 0.15]);   // corner boards
        if (gable) translate([-0.1, PLATE - 0.05, -0.15]) cube([len + 0.2, 0.5, 0.15]);   // belt under the gable shingles
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
    }
}
module face(side) {
    if (side == 0) FT() rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}

// ---- squared bay under the main eave ------------------------------------------------------
module bay_body() FT() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    paint("walls") difference() {
        translate([x0, W - 0.01, FLOOR]) cube([bw, BAYD, PLATE - FLOOR - 0.3]);
        for (v = [FLOOR + 0.45 : 0.45 : PLATE - 0.4]) {
            translate([x0 - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
            for (u = [x0 - GROOVE + 0.01, x0 + bw - 0.01]) translate([u, W + 0.1, v]) cube([GROOVE, BAYD, 0.05]);
        }
    }
    paint("skirt") translate([x0, W - 0.01, 0.5]) cube([bw, BAYD, FLOOR - 0.5]);
    paint("trim") {
        translate([x0 - 0.15, W, FLOOR - 0.1]) cube([bw + 0.3, BAYD + 0.15, 0.45]);
        translate([x0 - 0.15, W, PLATE - 0.9]) cube([bw + 0.3, BAYD + 0.15, 0.6]);       // frieze under the eave
        for (u = [x0 - 0.15, x0 + bw - 0.4]) translate([u, W + BAYD - 0.4, FLOOR]) cube([0.55, 0.55, PLATE - FLOOR - 0.3]);   // corner posts
    }
    for (k = [-2.4, 0, 2.4]) translate([x0 + bw / 2 + k, W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        window(2.0, WH, WS);
    for (s = [0, 1]) translate([s ? x0 + bw + 0.01 : x0 - 0.01, W + BAYD / 2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8)
        window(1.3, WH, WS);
}

// ---- roof: two flat panels with shingle courses, fascia and barge boards -------------------
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.2, -0.5]) cube([Lr, 0.2, 0.5]);                       // fascia
        for (u = [0, Lr - 0.2]) translate([u, 0, -0.6]) cube([0.2, S, 0.6]);      // barge boards
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- knee brackets: along both eaves and under the rakes at the corners ---------------------
module knee2d(d, h, slope) union() {     // x out from the wall, y up; top follows the roof underside
    polygon([[0, 0], [0.3, 0], [0.3, h - 0.3], [d, h - slope * d - 0.3], [d, h - slope * d], [0, h]]);   // post + arm
    polygon([[0.3, 0.4], [d * 0.8, h - slope * d * 0.8 - 0.3], [d * 0.8 - 0.45, h - slope * (d * 0.8 - 0.45) - 0.3], [0.3, 1.0]]);  // brace
}
module knee(d, h, slope = R) rotate([90, 0, 0]) translate([0, 0, -0.125]) linear_extrude(0.25) knee2d(d, h, slope);
KH = 2.4;  KD = OV - 0.4;
BRX = [2, 13, 20, 27, 34, 38];
module brackets() FT() paint("trim") {
    for (x = BRX, s = [0, 1]) translate([x, s ? W : 0, PLATE - KH]) rotate([0, 0, s ? 90 : -90]) knee(KD, KH - 0.05);
    for (e = [0, 1], y = [1, W - 1]) translate([e ? L : 0, y, PLATE - KH]) rotate([0, 0, e ? 0 : 180]) knee(RAKE - 0.4, KH, 0);
}

// ---- chimneys ------------------------------------------------------------------------------
CHTOP = RIDGE + 2.5;
module chimneys() FT() paint("chimney") for (c = CHIMS) difference() {
    union() { translate([c[0] - 0.67, c[1] - 0.67, PLATE]) cube([1.33, 1.33, CHTOP - PLATE]);
              translate([c[0] - 0.85, c[1] - 0.85, CHTOP - 0.4]) cube([1.7, 1.7, 0.4]); }
    translate([c[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)       // sit on the town-side slope
        polygon([[-5, -5], [W / 2 + 1, -5], [W / 2 + 1, PLATE + RT + R * (W / 2 + 1) - 0.05],
                 [-5, PLATE + RT + R * (-5) - 0.05]]);
}

// ---- name boards on both end walls --------------------------------------------------------
SIGNZ = WS + WH + 1.4;
module boards() for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 4.2, SIGNZ - 0.6, -0.2]) cube([8.4, 1.2, 0.2]);
    paint("letters") translate([W / 2, SIGNZ, -0.3])
        linear_extrude(0.12) text(NAME, size = 0.75, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// ---- cinder platform along the track side (ESTIMATE) -----------------------------------------
TPL = [-15, L + 30, 10, 0.4];
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              for (x = [13.6, 37.5]) translate([x - 2, W, 0]) cube([4, 1.6, (FLOOR + TPL[3]) / 2]); }   // door steps
    for (y = [W + 0.6 : 0.6 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.03]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- body --------------------------------------------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false);
    face(1) wall_painted(L, false);
    face(2) wall_painted(W, true);
    face(3) wall_painted(W, true);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}
module assembled() { body(); main_roof(); chimneys(); brackets(); platform(); }

// ---- kit: lay parts flat and cut them to the print bed ------------------------------------
module tiles(ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall"));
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
EH = PLATE + R * W / 2 + 0.2;
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -0.6, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "end_west") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-0.7, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "end_east") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.5), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.6, W, 0, BAYX[1] - BAYX[0] + 1.2, BAYD + 1, PLATE); }
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimneys") for (i = [0, 1]) translate([i * ft(4), 0, ft(CHTOP)]) rotate([180, 0, 0])
        translate([-ft(CHIMS[i][0]), -ft(CHIMS[i][1]), 0]) intersection() { chimneys(); fbox(CHIMS[i][0] - 1.5, CHIMS[i][1] - 1.5, 0, 3, 3, 60); }
    if (PART == "brackets") FT() paint("trim") for (i = [0 : len(BRX) * 2 + 3]) translate([(i % 8) * 3.2, floor(i / 8) * 3.4, 0])
        linear_extrude(0.25) knee2d(i < len(BRX) * 2 ? KD : RAKE - 0.4, KH, i < len(BRX) * 2 ? R : 0);
    if (PART == "platform") tiles(TPL[1], TPL[2] + 1.7) translate([-ft(TPL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Boylston depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
