// =====================================================================
//  MILWAUKEE ROAD - CEDAR FALLS, WASH. DEPOT (c. 1910-1988)
//  C.M.&P.S. / C.M.&St.P. wood depot at the Cedar Falls yard, west slope of Snoqualmie Pass,
//  next to Substation No. 26 (Cedar_Falls_Substation.scad). Rib Side Works, 9 Dec 2026.
//  FIRST SHAPE MODEL from photos only. No drawing has been found (MPL has none online).
//
//  KNOWN (photos, see README)
//   - One-storey frame depot with a steep HIP roof, wide eaves and one brick chimney on the ridge.
//   - At the east end a lower, flatter HIP roof covers what was first an OPEN PASSENGER SHELTER
//     on square columns (1910-1915 photos: Snoqualmie Valley Museum PO.094.0002, PO.092.0031,
//     Dorpat). "CEDAR FALLS" is lettered on the shelter's eave board (track side and east end).
//   - The main room has a long band of tall windows on the track side; dark wainscot below the
//     sills, a light frieze above the window heads.
//   - By the 1970s the shelter is closed in with siding and holds the freight room: a door in the
//     east end with a "CEDAR FALLS" board above it (colour slide Dec 1973, Flickr tigerzombie
//     8065725219; brownlg34 5762561364 late 1970s). Walls off-white vertical boards over a
//     blue-grey wainscot, dark shingle roof.
//   - 1912-1920s: Seattle City Light electric sign "SEATTLE - America's best lighted city - 40 miles"
//     on two poles east of the shelter (PO.094.0002, PO.092.0031).
//   - Depot built c.1910, passengers to 1961, freight office to 1980. Sold 1988, taken down and
//     rebuilt as a house in south King County (MyNorthwest). The site (south of Rattlesnake Lake,
//     east of the watershed centre entrance) is under trees today (Google Earth 5/2025).
//
//  ESTIMATE (flag - every size is scaled from photos, people about 5 ft 4 in)
//   - Body 22 ft wide; enclosed depot 44 ft long; shelter / freight end 20 ft long.
//   - Wall plate (flat soffit) 11.6 ft above grade, floor 1.3 ft, eaves 3.5 ft, main roof 9 in 12,
//     shelter roof 5.4 in 12.
//   - Every window and door place and size; the chimney place; the shelter column spacing.
//   - ERA 1 colours are a guess from b/w photos (dark wainscot, mid body, light frieze and
//     columns). ERA 2 colours follow the 1973 colour slide.
//   - SEATTLE sign size and lettering (read from 600 px snapshots).
//
//  x along the track, x = 0 WEST end, y = 0 town (back) side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = 1910-1930s (open shelter, SEATTLE sign),
//  ERA 2 = 1950s-1980 (shelter closed in as the freight room).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_west", "end_east", "floor", "roof_main", "roof_east",
//    "chimney", "platform",
//    ERA 1: "shelter_track", "shelter_town", "shelter_end", "seattle_sign"
//    ERA 2: "frt_track", "frt_town", "frt_end"
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 1;
NAME    = "CEDAR FALLS";
COL_WAIN   = ERA == 1 ? "#3E342A" : "#7D8B96";   // wainscot: dark brown (guess) / blue-grey (1973)
COL_SIGN   = ERA == 1 ? "#E6DFC8" : "#E9E3C9";  COL_LETTER = "#1E1E1E";
// ---- rsw_depot.scad (copied in so this kit file stands alone) ----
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

FLOOR = 1.3;  WAIN = 3.0;
COL_BODY  = ERA == 1 ? "#77684F" : "#DCDBD4";    // olive-brown (guess) / off-white (1973)
COL_TRIM  = ERA == 1 ? "#E4DCC4" : "#E9E8E2";    // cream / white
COL_ROOF  = "#4E4A46";  COL_DOOR = ERA == 1 ? "#4A3A2A" : "#BEBFB8";
COL_SASH  = ERA == 1 ? "#E4DCC4" : "#EDEDE8";
COL_PLAT  = ERA == 1 ? "#8A7A66" : "#7D7A74";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["wainscot", COL_WAIN], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["pole", "#5E4A36"]];

L1 = 44;  L2 = 20;  L = L1 + L2;  W = 22;  PLATE = 11.6;  OV = 3.5;
R1 = 0.75;  R2 = 0.45;                   // roof rise per ft: main, east end
EZ = PLATE + 0.6;                        // top of the fascia; the flat soffit is at the wall plate
RUN = W / 2 + OV;
RIDGE1 = EZ + R1 * RUN;  RIDGE2 = EZ + R2 * RUN;
WS = FLOOR + WAIN;  WH = 5.8;  WW = 2.6;  HEAD = WS + WH + 0.5;
CHIM = 16;
PL = [-12, L + 32, 12, 1.0];             // platform: x0, length, width, height (track side)

MAIN = [0, L1, 0, W, PLATE, R1, 5, OV, 0];
FRT  = [L1, L2, 0, W, PLATE, R2, 5, OV, 0];
// windows [x, side, w, h, sill]; doors [x, side, w, h, type]   (side 0 town, 1 track, 2 west, 3 east)
WINS = concat(
    [for (x = [4, 7.2, 16.2, 19.0, 21.8, 24.6, 33.5, 37.0, 40.5]) [x, 1, WW, WH, WS]],    // track side band
    [for (x = [5, 9, 21, 31, 38.5]) [x, 0, WW, WH, WS]],                                  // town side
    [[7, 2, WW, WH, WS], [15, 2, WW, WH, WS]],                                            // west end
    [[5, 3, WW, WH, WS], [17, 3, WW, WH, WS]]);                                           // east end (in the shelter)
DOORS = [[11.5, 1, 3.5, 7.5, 0], [29, 1, 3.5, 7.5, 0], [15, 0, 3, 7, 0], [11, 3, 3.5, 7.5, 0]];
// ERA 2 freight room (closed-in shelter): x along the freight room from x = L1
FWINS  = [[L1 + 6, 0, WW, WH, WS]];
FDOORS = [[L1 + 11, 1, 6, 8, 2], [W / 2, 3, 5, 7, 2]];

module FT() scale(304.8 / SCALE) children();

// ---- wall dressing: board wainscot below the belt, battens above, frieze (ERA 1) -------------
function opens(s, F) = [for (o = concat(F == 0 ? WINS : FWINS)) if (o[1] == s) [o[0] - o[2] / 2 - 0.4, o[0] + o[2] / 2 + 0.4, o[4] - 0.4, o[4] + o[3] + 0.6],
                        for (o = concat(F == 0 ? DOORS : FDOORS)) if (o[1] == s) [o[0] - o[2] / 2 - 0.4, o[0] + o[2] / 2 + 0.4, FLOOR, FLOOR + o[3] + (o[4] == 2 ? 0.4 : 1.7)]];
// one wall face drawn in its own (u along the wall, z up) plane, 0.07 ft proud
module face_dress(len, ops, top) {
    difference() {
        union() {
            paint("wainscot") for (z = [0.9 : 0.55 : WS - 0.75]) translate([0.05, z, 0]) cube([len - 0.1, 0.5, 0.07]);
            paint("walls") for (u = [0.6 : 1.1 : len - 0.4]) translate([u - 0.08, WS + 0.2, 0]) cube([0.16, top - WS - 0.2, 0.09]);
            if (ERA == 1) paint("trim") translate([0.05, HEAD, 0]) cube([len - 0.1, top - HEAD, 0.05]);
        }
        for (o = ops) translate([o[0], o[2], -1]) cube([o[1] - o[0], o[3] - o[2], 3]);
    }
}
// place it on face s of block B (u = x for long sides, u = y for ends)
module dress(B, s, F) {
    x0 = B[0]; l = B[1];
    ops = [for (o = opens(s, F)) s >= 2 ? o : [o[0] - x0, o[1] - x0, o[2], o[3]]];
    FT() if (s == 0) translate([x0, 0, 0]) rotate([90, 0, 0]) face_dress(l, ops, PLATE);
    else if (s == 1) translate([x0 + l, W, 0]) rotate([90, 0, 180]) face_dress(l, [for (o = ops) [l - o[1], l - o[0], o[2], o[3]]], PLATE);
    else if (s == 2) translate([x0, W, 0]) rotate([90, 0, -90]) face_dress(W, [for (o = ops) [W - o[1], W - o[0], o[2], o[3]]], PLATE);
    else translate([x0 + l, 0, 0]) rotate([90, 0, 90]) face_dress(W, ops, PLATE);
}

// ---- roofs: solid hip shells with a fascia band -------------------------------------------------
// hip roof over [xa, xb] (eave line), hip at the west end only if hw, at the east end only if he
module hip(xa, xb, rise, hw = true, he = true) FT() {
    rz = EZ + rise * RUN;
    paint("roof") hull() {
        translate([xa, -OV, EZ - 0.6]) cube([xb - xa, W + 2 * OV, 0.6]);
        translate([hw ? xa + RUN : xa, W / 2 - 0.05, rz - 0.6]) cube([(he ? xb - RUN : xb) - (hw ? xa + RUN : xa), 0.1, 0.6]);
    }
    paint("trim") difference() {                                 // fascia band round the eave
        translate([xa, -OV, EZ - 1.1]) cube([xb - xa, W + 2 * OV, 1.1]);
        translate([xa + (hw ? 0.25 : -1), -OV + 0.25, EZ - 2]) cube([xb - xa - (hw ? 0.25 : -1) - (he ? 0.25 : -1), W + 2 * OV - 0.5, 3]);
    }
    paint("trim") for (x = [xa + 1.5 : 2 : xb - 1]) for (s = [0, 1])  // rafter tails under the eave
        translate([x - 0.1, s ? W : -OV + 0.25, EZ - 1.05]) cube([0.2, OV - 0.25, 0.45]);
}
module roof_main() hip(-OV, L1 + OV, R1);
XE0 = L1 - 6;                            // the east roof starts under the main roof's east hip
module roof_east() {
    hip(XE0, L + OV, R2, false, true);
    if (ERA == 1) FT() {                 // ERA 1: name lettered on the shelter's eave boards (1915 photos)
        translate([L + OV - 3, W + OV + 0.01, 0]) rotate([90, 0, 180]) name_board(L2 - 4, EZ - 0.55);
        translate([L + OV + 0.01, -OV + 1.5, 0]) rotate([90, 0, 90]) name_board(W + 2 * OV - 3, EZ - 0.55);
    }
}

module chimney() FT() paint("chimney") {
    zb = RIDGE1 - 2.5;
    translate([CHIM - 0.8, W / 2 - 0.8, zb]) cube([1.6, 1.6, 2.5 + 3]);
    translate([CHIM - 1, W / 2 - 1, RIDGE1 + 2.5]) cube([2, 2, 0.5]);
}

// ---- ERA 1 open shelter: columns, eave beams, name boards ---------------------------------------
POSTS = [L1 + 0.7, L1 + L2 / 2, L + -2.4, L - 0.7];       // columns along each long side (pair at the east corner)
ENDP  = [0.7, W / 2 - 3.5, W / 2 + 3.5, W - 0.7];         // columns across the east end
module column(x, y) {
    paint("trim") { fbox(x - 0.6, y - 0.6, 0.5, 1.2, 1.2, PLATE - 1.6);
                    fbox(x - 0.75, y - 0.75, 0.5, 1.5, 1.5, 0.8);            // base
                    fbox(x - 0.75, y - 0.75, PLATE - 1.9, 1.5, 1.5, 0.4); }  // cap
}
module name_board(len, zc) {             // board in the (u, z) plane, letters on +z face
    paint("sign") translate([0, zc - 0.9, 0]) cube([len, 1.8, 0.15]);
    paint("letters") translate([len / 2, zc, 0.1]) linear_extrude(0.12)
        resize([min(len - 2, 0.75 * len(NAME)), 0], auto = [true, true])
            text(NAME, size = 1, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module shelter_side(s) {                 // s 0 town, 1 track
    y = s ? W - 0.7 : 0.7;
    for (x = POSTS) column(x, y);
    paint("trim") fbox(L1, s ? W - 1.3 : 0, PLATE - 1.5, L2, 1.3, 1.5);            // eave beam
    if (s == 0) paint("trim") { fbox(L1 + 1.3, 0.5, 3.6, L2 - 2.6, 0.35, 0.35);    // town side rail
                                for (x = [L1 + 2.5 : 1.5 : L - 2]) fbox(x, 0.6, 1.0, 0.15, 0.15, 2.6); }
}
module shelter_end() {
    for (y = ENDP) column(L - 0.7, y);
    paint("trim") fbox(L - 1.3, 0, PLATE - 1.5, 1.3, W, 1.5);
}
module shelter() {
    paint("foundation") fbox(L1, 0, 0, L2, W, FLOOR);                  // shelter floor at platform level
    shelter_side(0); shelter_side(1); shelter_end();
}

// ---- ERA 2 freight room: the shelter closed in -----------------------------------------------
module frt_room() {
    depot(blocks = [FRT], wins = FWINS, doors = FDOORS);
    dress(FRT, 0, 1); dress(FRT, 1, 1); dress(FRT, 3, 1);
    FT() translate([L + 0.01, W / 2 - 6, 0]) rotate([90, 0, 90]) name_board(12, FLOOR + 7 + 1.6);   // board over the end door
    paint("trim") fbox(L + 0.01, W / 2 - 3.5, FLOOR + 7, 0.3, 7, 0.3);
    paint("platform") fbox(L, W / 2 - 4, 0, 4, 8, FLOOR - 0.2);                      // step at the end door
}

// ---- SEATTLE electric sign (Seattle City Light, 1912) - ERA 1 --------------------------------
SX = L + 18;  SY = W - 2;                // sign place, ESTIMATE
module seattle_board() {                 // in the (u, z) plane, 16 x 9 ft, face +z
    paint("pole") difference() { cube([16, 9, 0.3]); translate([0.4, 0.4, -1]) cube([15.2, 8.2, 3]); }
    paint("pole") translate([0.3, 0.3, 0]) cube([15.4, 8.4, 0.12]);              // solid back: lettered on the track face only
    paint("pole") for (z = [3, 6.4]) translate([0, z, 0]) cube([16, 0.3, 0.3]);
    paint("sign") {
        translate([8, 7.6, 0.2]) linear_extrude(0.15) text("AMERICA'S BEST LIGHTED CITY", size = 0.62, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        translate([8, 4.7, 0.2]) linear_extrude(0.2) resize([12, 0], auto = [true, true]) text("SEATTLE", size = 2.2, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        translate([8, 1.6, 0.2]) linear_extrude(0.15) text("40 MILES", size = 0.9, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}
module seattle_sign() {
    paint("pole") for (dx = [1.5, 14.5]) translate([ft(SX - 8 + dx), ft(SY), 0]) cylinder(d = ft(1.0), h = ft(30), $fn = 12);
    FT() translate([SX + 8, SY + 0.6, 18]) rotate([90, 0, 180]) seattle_board();
}

// ---- platform -------------------------------------------------------------------------------
module platform() FT() paint("platform") difference() {
    translate([PL[0], W, 0]) cube([PL[1], PL[2], PL[3]]);
    if (ERA == 1) for (x = [PL[0] + 0.5 : 0.5 : PL[0] + PL[1] - 0.2]) translate([x, W - 1, PL[3] - 0.06]) cube([0.05, PL[2] + 2, 1]);
}

// ---- the body: enclosed depot walls and everything on them, no roof ---------------------------
module body() {
    depot(blocks = [MAIN], wins = WINS, doors = DOORS);
    dress(MAIN, 0, 0); dress(MAIN, 1, 0); dress(MAIN, 2, 0);
    if (ERA == 1) dress(MAIN, 3, 0);
}

module assembled() {
    body();
    if (ERA == 1) { shelter(); seattle_sign(); } else frt_room();
    roof_main(); roof_east(); chimney();
    platform();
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
// long wall of block [x0, len] cut from geometry g (children), laid face up
module long_wall(x0, len, s) {
    if (s == 1) tiles(len + 1, PLATE + 0.1)
        translate([ft(0.5 - x0), ft(PLATE), -ft(W - 0.5)]) rotate([90, 0, 0])
            intersection() { children(); fbox(x0 - 0.5, W - 0.5, 0, len + 1, 2, PLATE); }
    else tiles(len + 1, PLATE + 0.1)
        translate([ft(0.5 - x0), 0, ft(0.5)]) rotate([-90, 0, 0])
            intersection() { children(); fbox(x0 - 0.5, -1.5, 0, len + 1, 2, PLATE); }
}
// end wall at x = xe (outer face toward -x if west), fits between the long walls
module end_wall(xe, west) tiles(PLATE, W - 1)
    if (west) translate([0, -ft(0.5), ft(0.5)]) rotate([0, 90, 0])
        intersection() { children(); fbox(-0.6, 0.5, 0, 1.1, W - 1, PLATE); }
    else translate([ft(PLATE), -ft(0.5), -ft(xe - 0.5)]) rotate([0, -90, 0])
        intersection() { children(); fbox(xe - 0.5, 0.5, 0, 1.1, W - 1, PLATE); }
// roof laid as built (upright), cut into tiles, moved to the origin
module roof_part(xa, xb) tiles(xb - xa, W + 2 * OV)
    translate([-ft(xa), ft(OV), -ft(EZ - 1.1)]) children();
module kit() {
    if (PART == "wall_track") long_wall(0, L1, 1) body();
    if (PART == "wall_town")  long_wall(0, L1, 0) body();
    if (PART == "end_west")   end_wall(0, true) body();
    if (PART == "end_east")   end_wall(L1, false) body();
    if (PART == "floor") tiles(L - 1, W - 1) FT() paint("foundation") cube([L - 1.02, W - 1.02, 0.4]);
    if (PART == "roof_main") roof_part(-OV, L1 + OV) roof_main();
    if (PART == "roof_east") roof_part(XE0, L + OV) roof_east();
    if (PART == "chimney") translate([0, 0, -ft(RIDGE1 - 2.5)]) translate([-ft(CHIM - 1), -ft(W / 2 - 1), 0]) chimney();
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
    if (ERA == 1) {
        if (PART == "shelter_track") long_wall(L1, L2, 1) shelter_side(1);
        if (PART == "shelter_town")  long_wall(L1, L2, 0) shelter_side(0);
        if (PART == "shelter_end")   tiles(PLATE, W) translate([ft(PLATE), 0, -ft(L - 1.3)]) rotate([0, -90, 0])
                                         intersection() { shelter_end(); fbox(L - 1.3, -1, 0, 2, W + 2, PLATE); }
        if (PART == "seattle_sign") {
            tiles(16.5, 9.5) FT() seattle_board();
            echo("seattle_sign: poles are 1 ft dowels 30 ft long (G 10.5 mm x 315 mm, O 6.4 x 190, HO 3.5 x 105)");
        }
    }
    if (ERA == 2) {
        if (PART == "frt_track") long_wall(L1, L2, 1) frt_room();
        if (PART == "frt_town")  long_wall(L1, L2, 0) frt_room();
        if (PART == "frt_end")   end_wall(L, false) frt_room();
    }
}

if (PART == "all") assembled(); else kit();
echo(str("Cedar Falls depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE1)), " mm, platform ", round(ft(PL[1])), " mm"));
