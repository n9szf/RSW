// =====================================================================
//  HO SCALE KIT FILE (1:87), stand-alone, made from ../Malden_Depot.scad - edit that file, not this one.
//  MILWAUKEE ROAD - MALDEN, WASH. DIVISION DEPOT (1909)
//  Headquarters of the Columbia Division (Avery - Cle Elum) 1909 - about 1918. Whitman County.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL from photos; no plan of this depot found.
//
//  KNOWN (photos and histories)
//   - Built 1909 with the roundhouse (HistoryLink 23552; spokanehistorical 421). The dispatcher's
//     office was in the depot ATTIC until the headquarters building went up in 1911
//     (milwelectric.org Malden tour, c.1910 photo). Taken down in the 1970s-80s.
//   - Photos: postcard "C.M.&P.S. Ry. Station, Malden, Wash." (about 1909-10, C.F. Ledbetter),
//     first Olympian 29 May 1911 (two views from the track side), 29 Nov 1974 town side in colour
//     (D. Klawunder, Cascade Rail Foundation CRF-DEK-CT-0055).
//   - One storey wood frame, drop siding with a wainscot below the belt course, wide eaves on
//     knee brackets. HIP roofs: a long low hip over most of the building and a TALLER hip over
//     the west part (the attic office). 1974: one chimney on the tall roof, one chimney and a round
//     ventilator on the low roof; about 1910: three chimneys. MALDEN name board on the end wall.
//   - 1974 colours: cream body, white fascia and trim, weathered dark wainscot, green shingles.
//   - MPL 8512 (Kittitas 1909 sheet) notes its office partition was also used at Malden.
//  ESTIMATE (to check against a plan, ICC valuation notes or a Sanborn map)
//   - Size 110 x 24 ft; tall block 40 ft long at the west end; wall 12 ft; pitches 6/12 low roof,
//     9/12 tall roof; eave 3 ft.
//   - Every door and window place (counted from the 1974 photo for the town side; track side
//     from the postcard and the 1911 views), the operator's bay, room use.
//   - About 1910 colours (dark body, dark trim) are a guess from the tones of a tinted postcard.
//   - Platform 220 x 16 ft.
//
//  x along the track, x = 0 WEST end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = about 1910 (three chimneys, plank platform, dark colours),
//  ERA 2 = 1974 (two chimneys and a ventilator, cream and green).
//  PART: "all" (assembled, coloured) or a kit part laid out for printing:
//    "body" (hollow walls with doors, windows, brackets; cut in pieces along the length),
//    "roof" (both hip roofs in one hollow shell, cut to the bed), "chimneys", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
COL_SIGN   = "#ECE8DC";
COL_LETTER = "#1E1E1E";
COL_WAIN   = ERA == 2 ? "#6F6152" : "#4A3328";   // set before the include so PAINTS can use it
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
FLOOR = 1.5;

COL_BODY = ERA == 2 ? "#DED5BB" : "#6E4433";   // cream 1974 / dark red-brown about 1910 (estimate)
COL_TRIM = ERA == 2 ? "#ECEAE2" : "#3E2C22";
COL_ROOF = ERA == 2 ? "#4E6A4B" : "#54504A";
COL_DOOR = ERA == 2 ? "#5E6B5A" : "#3E2C22";
COL_SASH = ERA == 2 ? "#ECEAE2" : "#3E2C22";
COL_PLAT = ERA == 2 ? "#55534F" : "#8A7A66";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK],
          ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER], ["iron", "#8C8F90"],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 110;  W = 24;  PLATE = 12;  OV = 3;
LA = 40;  RA = 0.75;  RB = 0.5;                 // tall west block length, roof rises per ft
A = [0,  LA,     0, W, PLATE, RA, 5, OV, 0];     // roof kind 5: roofs drawn below so the kit can lift them off
B = [LA, L - LA, 0, W, PLATE, RB, 5, OV, 0];
PLATE_A = PLATE + OV * (RA - RB);                // roof plate of the tall block, so both eaves line up
RIDGE_A = PLATE - OV * RB + RA * (W / 2 + OV);  // top of each roof (eave is OV*rise below the plate)
RIDGE_B = PLATE - OV * RB + RB * (W / 2 + OV);
WH = 5.4;  WS = 5.6;                             // window height and sill above grade

// town side (0) from the 1974 photo; track side (1) from the postcard and 1911 views
WINS = concat(
    [for (x = [5, 11, 17, 23, 33, 38, 44, 50, 73, 79]) [x, 0, 3, WH, WS]],
    [[57, 0, 2.2, 2.4, 8.0], [103, 0, 6, 3.2, 7.4]],
    [for (x = [6, 14, 22, 34, 46]) [x, 1, 3, WH, WS]],
    [for (x = [68 : 3.6 : 89]) [x, 1, 2.4, WH + 0.6, WS - 0.4]],                // waiting room: close-set tall sash
    [for (s = [2, 3], y = [7, 17]) [y, s, 3, WH, WS]]);
DOORS = [[63.5, 0, 3.5, 7.5, 0], [67, 0, 3.2, 7.5, 0], [87, 0, 3.5, 7.5, 0],
         [28, 1, 3.5, 7.5, 0], [62, 1, 3.5, 7.5, 0], [95, 1, 3.5, 7.5, 0], [104, 1, 6, 8, 1],
         [12, 3, 3.5, 7.5, 0]];
BAY = [54, 1, 10, 2.5];                           // operator's bay, track side (estimate)
CHIMS = ERA == 2 ? [[27, 12, RIDGE_A + 2.5], [87, 14, RIDGE_B + 2.2]]
                 : [[24, 12, RIDGE_A + 2.5], [36, 12, RIDGE_A + 2.5], [87, 14, RIDGE_B + 2.2]];
VENT = [76, 8];                                   // round roof ventilator (1974)
PL = [-30, 220, 16, 0.8];                         // platform x0, length, width, height

// ---- roofs (own module so the kit can print them apart) -------------------------------
module roofs() { roof(A[0], A[1], A[2], A[3], PLATE_A, RA, 0, OV); roof(B[0], B[1], B[2], B[3], PLATE, RB, 0, OV); }
module roof_solids() union() { roof_solid(-OV, LA + 2 * OV, -OV, W + 2 * OV, PLATE - OV * RB, RA, 0);
                              roof_solid(LA - OV, L - LA + 2 * OV, -OV, W + 2 * OV, PLATE - OV * RB, RB, 0); }
module roof_shell() paint("roof") difference() {          // hollow shell for printing, 0.8 ft thick
    roof_solids();
    translate([0, 0, -ft(0.8)]) union() {
        roof_solid(-OV + 0.8, LA + 2 * OV - 1.6, -OV + 0.8, W + 2 * OV - 1.6, PLATE - OV * RB, RA, 0);
        roof_solid(LA - OV + 0.8, L - LA + 2 * OV - 1.6, -OV + 0.8, W + 2 * OV - 1.6, PLATE - OV * RB, RB, 0); }
}

// ---- knee brackets under the eaves (every 6 ft clear of openings) -------------------------
OPEN = concat(WINS, DOORS);
function clear(x, s) = len([for (o = OPEN) if (o[1] == s && abs(x - o[0]) < o[2] / 2 + 0.6) 1]) == 0
                       && (s == 0 || abs(x - BAY[0]) > BAY[2] / 2 + 1);
module brackets() paint("trim") {
    for (s = [0, 1], x = [2.5 : 5.5 : L - 2]) if (clear(x, s)) {
        soffit = PLATE - OV * RB - 0.6;
        translate([ft(x), s ? ft(W) : 0, ft(soffit - 1.8)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.8, 1.8);
    }
    for (e = [0, 1], y = [3, 12, 21]) {
        soffit = PLATE - OV * RB - 0.6;
        translate([e ? ft(L) : 0, ft(y), ft(soffit - 1.8)]) rotate([0, 0, e ? -90 : 90]) bracket(OV * 0.8, 1.8);
    }
}
// wainscot band below the belt course (darker paint in both eras)
module wainscot() paint("wainscot") difference() {
    fbox(-0.1, -0.1, 0.9, L + 0.2, W + 0.2, FLOOR + WAIN - 1.1);
    fbox(0.2, 0.2, 0, L - 0.4, W - 0.4, 10);
}
// operator's bay with its own little hip roof under the eave
module op_bay() {
    bay(B, BAY[0], 1, BAY[2], BAY[3], PLATE, 0);
    paint("roof") hull() { fbox(BAY[0] - BAY[2] / 2 - 0.3, W, PLATE - OV * RB - 1.4, BAY[2] + 0.6, BAY[3] + 0.4, 0.3);
                           fbox(BAY[0] - BAY[2] / 2 + 1, W, PLATE - OV * RB - 0.7, BAY[2] - 2, 0.3, 0.3); }
}
module name_board(e) {                              // MALDEN board on each end wall
    paint("sign") translate([e ? ft(L) : -ft(0.15), ft(W / 2 - 4), ft(9.4)]) cube([ft(0.15), ft(8), ft(1.3)]);
    paint("letters") translate([e ? ft(L + 0.13) : -ft(0.25), ft(W / 2), ft(10.05)]) rotate([90, 0, e ? 90 : -90])
        linear_extrude(ft(0.12)) text("MALDEN", size = ft(0.8), font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module chimney(c) paint("chimney") {
    fbox(c[0] - 0.9, c[1] - 0.9, PLATE, 1.8, 1.8, c[2] - PLATE);
    fbox(c[0] - 1.1, c[1] - 1.1, c[2] - 0.5, 2.2, 2.2, 0.5);
}
module vent() paint("iron") {                       // round ventilator on the low roof (ERA 2)
    z = PLATE - OV * RB + RB * (VENT[1] + OV) ;
    translate([ft(VENT[0]), ft(VENT[1]), ft(z - 1)]) cylinder(r = ft(0.9), h = ft(3.2), $fn = 24);
    translate([ft(VENT[0]), ft(VENT[1]), ft(z + 2.2)]) cylinder(r1 = ft(1.4), r2 = ft(0.5), h = ft(1), $fn = 24);
}
module platform() paint("platform") difference() {
    fbox(PL[0], W, 0, PL[1], PL[2], PL[3]);
    if (ERA == 1) for (x = [PL[0] + 0.5 : 0.55 : PL[0] + PL[1] - 0.2]) fbox(x, W - 1, PL[3] - 0.06, 0.05, PL[2] + 2, 1);
}

// the depot body: walls with openings and trim, no roofs
module body() {
    depot(blocks = [A, B], wins = WINS, doors = DOORS, main = 1);
    wainscot(); brackets(); op_bay();
    name_board(0); name_board(1);
}
// hollow body for printing: 0.6 ft walls, open bottom, 0.4 ft floor ledge
module body_shell() difference() {
    body();
    fbox(0.6, 0.6, -1, L - 1.2, W - 1.2, PLATE + 1);
}

module assembled() {
    body(); roofs();
    for (c = CHIMS) chimney(c);
    if (ERA == 2) vent();
    platform();
}

// ---- kit: cut parts to the print bed ---------------------------------------------------------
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
module kit() {
    // body stands upright; pieces are cut across the length (glue the joints, a floor card inside helps)
    if (PART == "body") tiles(L + 4, W + 8) translate([ft(2), ft(4), 0]) body_shell();
    if (PART == "roof") tiles(L + 2 * OV, W + 2 * OV) translate([ft(OV), ft(OV), -ft(PLATE - OV * RB)]) roof_shell();
    if (PART == "chimneys") for (i = [0 : len(CHIMS) - 1]) translate([i * ft(4), 0, 0])
        translate([-ft(CHIMS[i][0]), -ft(CHIMS[i][1]), -ft(PLATE)]) difference() { chimney(CHIMS[i]); roof_solids(); }   // sits on the roof
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Malden depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE_A)), " mm high, platform ", round(ft(PL[1])), " mm"));
