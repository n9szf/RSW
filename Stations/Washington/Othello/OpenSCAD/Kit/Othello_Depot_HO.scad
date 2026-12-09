// =====================================================================
//  HO SCALE KIT FILE (1:87), stand-alone, made from ../Othello_Depot.scad - edit that file, not this one.
//  MILWAUKEE ROAD - OTHELLO, WASH. PASSENGER DEPOT AND LUNCHROOM (about 1910)
//  Division point at the EAST end of the Coast Division electrification (Othello - Avery
//  was never wired). Adams County. Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL.
//
//  KNOWN
//   - 25 x 125 ft, one storey, wood frame (City of Othello history timeline). Crew lunchroom
//     ("Interstate beanery", later "the Beanery") in the NORTH half (timeline; Big Bend
//     Railroad History, Hanford Branch post, 1913 excursion lunch "in the depot").
//   - Main line on the track side; railroad west = compass south here (milwelectric.org
//     Othello tour, 1910 Asahel Curtis view). Separate freight depot existed (HistoryLink 22988).
//   - Photos 1910 (Curtis), 1913 (Trade Extension excursion), about 1958 (Ainsworth WWA-0398),
//     1976 (Gary Brown), 1977-80 (brownlg34 on Flickr, "OTHELLO__Lineside buildings" album):
//     straight GABLE roof with the ridge along the track, wide eaves on diagonal knee braces,
//     bead-board wainscot with drop siding above, tall 1-over-1 sash, brick chimneys on the
//     ridge, king-post stick truss in each gable with the OTHELLO name board under it,
//     a lower gabled annex on the north end (1976-1980 photos, not in 1913), light body with
//     dark trim and a dark roof in the 1958-1980 photos.
//   - Gone: the city timeline says no railroad structures were left by 1999; the site by Main
//     Street is empty on Google Earth (Feb 2026 imagery).
//  ESTIMATE (no plan found; MPL digital collections have no Othello drawing, Dec 2026)
//   - wall height 12 ft, roof pitch 5.4/12, eave 4 ft, rake 2 ft, every door and window place
//     and size, the operator's bay (place and size), room layout south half (baggage room at
//     the south end, waiting rooms, office), chimney count/places, annex size 12 x 17 ft,
//     platform size, ALL colours.
//
//  x along the track, x = 0 SOUTH (railroad west) end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = 1910-1940 (no annex, plank platform),
//  ERA 2 = 1950-1980 (north annex, paved platform).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_south", "end_north", "floor", "roof" (print 2),
//    "chimneys", "brackets", "annex" (ERA 2), "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
COL_SIGN   = "#ECE8DC";
COL_LETTER = "#1E1E1E";
// ---- rsw_depot.scad (Stations/_common), copied in so this kit file stands alone ----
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

// ---- end of rsw_depot.scad ----

// colours from the 1958-1980 photos (ESTIMATE): light body, dark trim, dark roof
COL_BODY = "#D6D2C6";  COL_TRIM = "#4A4540";  COL_ROOF = "#4B4946";
COL_DOOR = "#4A4540";  COL_PLAT = "#8A857C";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK],
          ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 125;  W = 25;  PLATE = 12;  R = 0.45;  OV = 4;  RAKE = 2;  T = 0.5;
A  = atan(R);  RT = T / cos(A);
RIDGE = PLATE + RT + R * W / 2;          // top of the roof at the ridge
ANNEX = ERA == 2;
AL = 12;  AY0 = 4;  AW = 17;  APLATE = 10;  AOV = 1.5;
WH = 5.4;  WS = 5.4;                     // tall sash: height, sill above grade
CHIMS = [30, 72, 110];
PL = [-20, 190, 16, 1.2];                // platform: x0, length, width, height

MAIN = [0, L, 0, W, PLATE, R, 5, OV, 0];
WINS = concat(
    [for (x = [21, 34, 50, 60, 66, 84, 92, 100, 108, 116]) [x, 1, 3, WH, WS]],     // track side
    [for (x = [22, 30, 38, 46, 54, 70, 78, 86, 104, 112, 120]) [x, 0, 3, WH, WS]], // town side
    [for (s = [2, 3], y = [6, 19]) [y, s, 3, WH, WS]]);                             // ends
DOORS = [[10, 1, 6, 8, 1], [29, 1, 3.5, 7.5, 0], [55, 1, 3.5, 7.5, 0], [77, 1, 3.5, 7.5, 0],
         [10, 0, 6, 8, 1], [62, 0, 3.5, 7.5, 0], [96, 0, 3.5, 7.5, 0]];
BAY = [42, 12, 2.5];                     // operator's bay, track side: x, width, depth

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }

// ---- eave brackets: placed every >= 6.5 ft where no opening is under them ----------------
OPEN = concat(WINS, DOORS);
function clear(x, s) = len([for (o = OPEN) if (o[1] == s && abs(x - o[0]) < o[2] / 2 + 0.7) 1]) == 0
                       && (s == 0 || abs(x - BAY[0]) > BAY[1] / 2 + 1.5);
function brk(s, x = 3, last = -99) = x > L - 3 ? [] :
    (clear(x, s) && x - last >= 6.5) ? concat([x], brk(s, x + 1, x)) : brk(s, x + 1, last);
BRK = [brk(0), brk(1)];
module bracket2d() {                     // knee brace in the (reach, z) plane, under the eave
    bar([0.15, 8.4], [0.15, PLATE - 0.15], 0.3);
    bar([0.15, 8.9], [2.6, PLATE - 2.6 * R - 0.15], 0.3);
    bar([0.15, PLATE - 0.15], [3.0, PLATE - 3.0 * R - 0.15], 0.3);
}
GZ = PLATE + R * 1.5 - 0.15;             // underside of the rake 1.5 ft in from a corner
module gbracket2d() {                    // brace under the gable rake overhang
    bar([0.15, GZ - 3.2], [0.15, GZ], 0.3);
    bar([0.15, GZ - 2.7], [1.6, GZ], 0.3);
    bar([0.15, GZ], [1.8, GZ], 0.3);
}
module brackets() FT() paint("trim") {
    for (x = BRK[1]) translate([x - 0.15, W, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (x = BRK[0]) translate([x - 0.15, 0, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (y = [1.5, W - 1.5]) {
        translate([0, y - 0.15, 0]) rotate([90, 0, 180]) linear_extrude(0.3) gbracket2d();
        if (!ANNEX) translate([L, y + 0.15, 0]) rotate([90, 0, 0]) linear_extrude(0.3) gbracket2d();
    }
}

// ---- operator's bay (own module so it stays under the eave) --------------------------------
module op_bay() FT() {
    x = BAY[0]; w = BAY[1]; d = BAY[2]; top = PLATE - d * R - 0.15;
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.7, d], [-w / 2 + d * 0.7, d]];
    fw = w - 2 * d * 0.7;
    paint("walls") translate([x, W - 0.01, 0.5]) linear_extrude(top - 0.5) polygon(pts);
    paint("trim") {
        translate([x, W, FLOOR + WAIN - 0.2]) linear_extrude(0.35) offset(delta = 0.15) polygon(pts);
        translate([x, W, top - 0.45]) linear_extrude(0.45) offset(delta = 0.2) polygon(pts);
        translate([x, W, 0.5]) linear_extrude(0.4) offset(delta = 0.15) polygon(pts);
    }
    paint("glass") translate([x - fw / 2 + 0.4, W + d - 0.04, WS]) cube([fw - 0.8, 0.12, WH - 0.6]);
    paint("sash") for (k = [1, 2]) translate([x - fw / 2 + 0.4 + k * (fw - 0.8) / 3 - 0.12, W + d, WS]) cube([0.24, 0.12, WH - 0.6]);
    for (s = [-1, 1]) {
        p0 = [s * w / 2, 0]; p1 = [s * (w / 2 - d * 0.7), d]; m = (p0 + p1) / 2;
        paint("glass") translate([x + m[0], W + m[1], WS]) rotate([0, 0, atan2(p1[1] - p0[1], p1[0] - p0[0])])
            translate([-0.8, -0.06, 0]) cube([1.6, 0.12, WH - 0.6]);
    }
}

// ---- gable ends: infill, king-post stick truss, OTHELLO name board -------------------------
module gable_wall(x0, y0, w, plate) FT() paint("walls")
    translate([x0, y0, plate]) rotate([90, 0, 90]) linear_extrude(0.5) polygon([[0, 0], [w, 0], [w / 2, R * w / 2]]);
module truss2d() {
    bar([0.2, PLATE - 0.2], [W - 0.2, PLATE - 0.2], 0.5);                     // tie
    bar([W / 2, PLATE - 0.2], [W / 2, PLATE + R * W / 2 - 0.3], 0.45);        // king post
    for (s = [-1, 1]) bar([W / 2, PLATE + 0.6], [W / 2 + s * 6, PLATE + R * (W / 2 - 6) - 0.3], 0.35);
    for (s = [-1, 1]) bar([W / 2 + s * 3.2, PLATE - 0.2], [W / 2 + s * 3.2, PLATE + R * (W / 2 - 3.2) - 0.3], 0.3);
}
module gable_trim(e) FT() {              // e 0 south end (x = 0), 1 north end (x = L)
    xo = e ? L : 0;  dir = e ? 1 : -1;
    paint("trim") translate([e ? L : -0.3, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.3) truss2d();
    if (!(e && ANNEX)) {
        paint("sign") translate([e ? L : -0.15, W / 2 - 4.5, PLATE - 2.1]) cube([0.15, 9, 1.4]);
        paint("letters") translate([e ? L + 0.13 : -0.25, 0, 0]) rotate([90, 0, 90])
            linear_extrude(0.12) translate([W / 2, PLATE - 1.4]) mirror([e ? 0 : 1, 0])
                text("OTHELLO", size = 0.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

// ---- roof: flat panels with shingle courses, fascia and barge boards -----------------------
module roof_panel(Lr, S, blo = true, bhi = true) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.55]) cube([Lr, 0.22, 0.55]);
        if (blo) translate([0, 0, -0.7]) cube([0.22, S, 0.7]);
        if (bhi) translate([Lr - 0.22, 0, -0.7]) cube([0.22, S, 0.7]);
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
MRUN = W / 2 + OV;  MS = MRUN / cos(A);  MLR = L + 2 * RAKE;
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimneys: stand on the ridge, V-notched underneath -------------------------------------
module chimney(x) FT() paint("chimney") intersection() {
    union() { translate([x - 0.8, W / 2 - 0.8, RIDGE - 1.5]) cube([1.6, 1.6, 4.5]);
              translate([x - 1, W / 2 - 1, RIDGE + 2.5]) cube([2, 2, 0.5]); }
    translate([x - 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(4)
        polygon([[W / 2 - 3, RIDGE - 3 * R], [W / 2, RIDGE], [W / 2 + 3, RIDGE - 3 * R], [W / 2 + 3, 40], [W / 2 - 3, 40]]);
}

// ---- annex (ERA 2), north end ---------------------------------------------------------------
ABLK = [L, AL, AY0, AW, APLATE, R, 5, 2, 0];
ARIDGE = APLATE + RT + R * AW / 2;
module annex() {
    block(ABLK);
    on_face(ABLK, L + 6, 1) window(3, 5, 3.5);
    on_face(ABLK, L + 6, 0) window(3, 5, 3.5);
    on_face(ABLK, AY0 + AW / 2, 3) door(3.5, 7, 0);
    gable_wall(L + AL - 0.5, AY0, AW, APLATE);
    for (s = [0, 1]) roof_place(L, AY0 + AW / 2, ARIDGE, s) roof_panel(AL + 1.5, (AW / 2 + AOV) / cos(A), false, true);
}

// ---- platform -------------------------------------------------------------------------------
module platform() FT() paint("platform") difference() {
    translate([PL[0], W, 0]) cube([PL[1], PL[2], PL[3]]);
    if (ERA == 1) for (y = [W + 0.5 : 0.5 : W + PL[2] - 0.2]) translate([PL[0] - 1, y, PL[3] - 0.06]) cube([PL[1] + 2, 0.05, 1]);
}

// ---- the depot body (walls and everything on them, no roof) ---------------------------------
module body() {
    depot(blocks = [MAIN], wins = WINS, doors = DOORS);
    op_bay();
    gable_wall(0, 0, W, PLATE);  gable_wall(L - 0.5, 0, W, PLATE);
    gable_trim(0);  gable_trim(1);
}

module assembled() {
    body(); brackets(); main_roof();
    for (x = CHIMS) chimney(x);
    platform();
    if (ANNEX) annex();
}

// ---- kit: lay parts flat and cut them to the print bed --------------------------------------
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
EH = RIDGE + 0.2;                        // end wall height with gable
module kit() {
    if (PART == "wall_track") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), ft(PLATE), -ft(W - 0.5)]) rotate([90, 0, 0])
            intersection() { body(); fbox(-0.5, W - 0.5, 0, L + 1, 4, PLATE); }
    if (PART == "wall_town") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), 0, ft(0.5)]) rotate([-90, 0, 0])
            intersection() { body(); fbox(-0.5, -1, 0, L + 1, 1.5, PLATE); }
    if (PART == "end_south") tiles(EH, W + 1)
        translate([0, ft(0.5), ft(0.5)]) rotate([0, 90, 0])
            intersection() { body(); union() { fbox(-0.6, 0.5, 0, 1.1, W - 1, PLATE); fbox(-0.6, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "end_north") tiles(EH, W + 1)
        translate([ft(EH), ft(0.5), -ft(L - 0.5)]) rotate([0, -90, 0])
            intersection() { body(); union() { fbox(L - 0.5, 0.5, 0, 1.1, W - 1, PLATE); fbox(L - 0.5, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "floor") tiles(L - 1, W - 1) FT() paint("foundation") cube([L - 1.02, W - 1.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimneys") for (i = [0 : len(CHIMS) - 1]) translate([i * ft(3), 0, ft(RIDGE + 3)])
        rotate([180, 0, 0]) translate([-ft(CHIMS[i]), -ft(W / 2), 0]) chimney(CHIMS[i]);
    if (PART == "brackets") FT() paint("trim") {
        n = len(BRK[0]) + len(BRK[1]);
        for (i = [0 : n - 1]) translate([(i % 10) * 3.6, floor(i / 10) * 5, 0]) translate([0, -8.2]) linear_extrude(0.3) bracket2d();
        for (i = [0 : 3]) translate([i * 2.6, -10, 0]) translate([0, -GZ + 3.4]) linear_extrude(0.3) gbracket2d();
    }
    if (PART == "annex" && ANNEX) tiles(AL + 2, AW + 4) translate([-ft(L - 0.01), -ft(AY0 - 2), 0]) annex();
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Othello depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ",
         round(ft(PL[1])), " mm platform, ridge ", round(ft(RIDGE)), " mm high"));
