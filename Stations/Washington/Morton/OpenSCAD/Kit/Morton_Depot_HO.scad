// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Morton_Depot.scad
//  MILWAUKEE ROAD - MORTON, WASH. DEPOT (Tacoma Eastern branch, built 1910)
//  Two-storey combination depot: freight room, office with operator's bay and
//  waiting room downstairs, agent's living rooms upstairs. Rib Side Works, 9 Dec 2026.
//
//  KNOWN (MPL MilwRoad 6318, C.M.&St.P. Puget Sound Lines drawing WB-1098,
//  "Morton Depot, Morton Wash. T.E. Branch, Plans, Section & Elevation", 25 Feb 1921,
//  drawn from notes from Anson's office. IN COPYRIGHT - used as reference only.)
//   - Outside 24'-0" x 52'-6". 1st floor: freight room 26'-9" (2" plank floor, 6'-0" x 6'-9"
//     sliding doors), office 11'-0" with a squared operator's bay 11'-0" wide on the track side,
//     waiting room 13'-11". Stair to the 2nd floor between freight room and office.
//   - 2nd floor full length: store room, hall, kitchen, dining room, sitting room, bed room.
//   - Section A-A: 1st storey 10'-0" ceiling, 2nd storey 8'-5" ceiling, ridge 26'-2" over the
//     floor, 2x6 rafters at 2'-0", eave overhang 4'-6", rake overhang 4'-0" (elevation).
//     1st storey 1/2 x 3-1/2 lap siding, 2nd storey and gables shingles, 1x8 belt between.
//   - 1st floor windows 8 lights 14x16; 2nd floor 4 lights 14x28; transoms over doors;
//     16 x 18 in brick chimney at the office / waiting room partition.
//   - Freight platform 10'-0" x 24'-0" across the freight end.
//   - Photos: Flickr Dan Haneckow 21 May 2000 (track side, before the move: whitewashed gray,
//     the bay runs up both storeys under the main eave); Mark Knoke (restored: red lap siding,
//     darker red shingles, white trim, MORTON board on the end wall).
//   - Moved 2005 from the Tubafor mill site to Fairhart Way (Google Earth Jul 2026 shows a
//     ~16 x 7.5 m building, matching 52'-6" x 24').
//  ESTIMATE (read off the drawing by scale, or not on it)
//   - floor 1'-9" above grade, wall plate 21 ft, pitch 8.2/12 (scaled from section A-A),
//     every window and door centre (scaled from plan and elevation to about +-1 ft), window
//     sizes, bay depth 3 ft, gable windows, freight door hoods, track platform, steps, sign place,
//     chimney height, ALL railroad-era colours. The restored end-wall balcony is not modelled.
//
//  x along the track, x = 0 FREIGHT end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = railroad era 1921-1980 (Milwaukee standard light gray / dark gray, ESTIMATE),
//  ERA 2 = restored 2005 on (red siding, dark red shingles, white trim, from photos).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_freight", "end_waiting", "bay", "floor",
//    "second_floor", "roof" (print 2), "chimney", "hoods", "freight_platform", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
COL_SHING  = ERA == 2 ? "#6E3A2E" : "#B2B2AB";   // upper shingles (new paint, set before the include)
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

COL_BODY   = ERA == 2 ? "#A4523D" : "#BDBDB6";   // lower lap siding
COL_TRIM   = ERA == 2 ? "#ECEBE4" : "#55585A";
COL_SASH   = COL_TRIM;
COL_ROOF   = "#4B4946";
COL_DOOR   = ERA == 2 ? "#ECEBE4" : "#55585A";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["shingles", COL_SHING], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 52.5;  W = 24;  TW = 0.5;          // outside length, width, wall thickness
FLOOR = 1.75;                          // floor above grade (ESTIMATE)
BELT  = FLOOR + 10.85;                 // 2nd floor line: 10'-0" ceiling + 2x10 joists
PLATE = BELT + 8.42 + 0.6;             // 8'-5" ceiling + plate
R = 8.2 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 4.5;  RAKE = 4;
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
BAYX = [27.5, 38.5];  BAYD = 3;        // operator's bay (both storeys), track side
CHIM = [38.3, 10.2];
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)

// ---- openings: [x, side, w, h, sill]   side 0 town, 1 track, 2 freight end (x = y), 3 waiting end
S1 = FLOOR + 2.8;  S2 = BELT + 1.2;
WINS = [
    [41.5, 1, 2.75, 5.5, S1], [32.8, 0, 2.75, 5.5, S1], [42.0, 0, 2.75, 5.5, S1],       // 1st floor
    [6.25, 3, 2.75, 5.5, S1], [17.75, 3, 2.75, 5.5, S1],
    [6.2, 1, 2.6, 4.2, S2], [17.2, 1, 2.6, 4.2, S2], [42.0, 1, 2.6, 4.2, S2],          // 2nd floor
    [6.5, 0, 2.6, 4.2, S2], [17.6, 0, 2.6, 4.2, S2], [33.0, 0, 2.6, 4.2, S2], [46.75, 0, 2.6, 4.2, S2],
    [6.75, 2, 2.6, 4.2, S2], [17.25, 2, 2.6, 4.2, S2], [6.25, 3, 2.6, 4.2, S2], [17.75, 3, 2.6, 4.2, S2],
    [W / 2, 2, 2.2, 3.4, PLATE + 0.8], [W / 2, 3, 2.2, 3.4, PLATE + 0.8]];               // gables
// doors: [x, side, w, h, type]  type 0 passenger with transom, 2 freight slider
DOORS = [[11.7, 1, 6, 6.75, 2], [12.0, 0, 6, 6.75, 2], [12.0, 2, 6, 6.75, 2],
         [25.6, 1, 2.67, 6.67, 0], [48.0, 1, 3, 7, 0], [48.0, 0, 3, 7, 0]];
// bay front: three windows with transoms below, three shorter above
BAYW1 = [[-3.4, 3.0], [0, 3.0], [3.4, 3.0]];

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()

// ---- wall slabs with siding courses cut into the outside face --------------------------------
// a wall drawn in its own frame: u along the wall, v up, outside face at w = 0, inside +w
module siding(len, top_at) {
    for (v = [0.5 + 0.29 : 0.29 : BELT - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);          // lap siding
    for (v = [BELT + 0.7 : 0.42 : top_at - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.06, GROOVE * 1.4]);  // shingles
}
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) {
    difference() { linear_extrude(TW) wall_shape(len, gable);
                   siding(len, gable ? PLATE + R * len / 2 : PLATE); }
    // paint split: shingles are everything above the belt
}
module wall_painted(len, gable) {
    paint("walls") intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, BELT, 3]); }
    paint("shingles") intersection() { wall_slab(len, gable); translate([-1, BELT, -1]) cube([len + 2, 40, 3]); }
    paint("trim") {
        translate([-0.1, BELT - 0.05, -0.15]) cube([len + 0.2, 0.67, 0.15]);   // 1x8 belt
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);            // water table
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, PLATE - 0.5, 0.15]);   // corner boards (wrap the corner)
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])   // rake board on the wall
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
    }
}
// place a wall-frame child on a face (outside at the face)
module face(side) {
    if (side == 0) FT() translate([0, 0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}

// ---- bay: both storeys, roofed by the main eave ------------------------------------------------
module bay_body() FT() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    paint("walls") difference() {
        translate([x0, W - 0.01, 0.5]) cube([bw, BAYD, BELT - 0.5]);
        for (v = [0.5 + 0.29 : 0.29 : BELT - 0.2]) {
            translate([x0 - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
            for (u = [x0 - GROOVE + 0.01, x0 + bw - 0.01]) translate([u, W + 0.1, v]) cube([GROOVE, BAYD, 0.05]);
        }
    }
    paint("shingles") intersection() {
        translate([x0, W - 0.01, BELT]) cube([bw, BAYD, 10]);
        translate([0, W, PLATE]) rotate([-A, 0, 0]) translate([-1, -1, -20]) cube([L + 2, 10, 20]);   // under the roof
    }
    paint("trim") {
        translate([x0 - 0.15, W, BELT - 0.05]) cube([bw + 0.3, BAYD + 0.15, 0.67]);
        translate([x0 - 0.15, W, 0.5]) cube([bw + 0.3, BAYD + 0.15, 0.5]);
        for (u = [x0 - 0.15, x0 + bw - 0.25]) translate([u, W + BAYD - 0.25, 0.5]) cube([0.4, 0.4, PLATE - BAYD * R - 1]);   // front corner boards
    }
    // windows on the front (+y) face
    for (k = BAYW1) translate([x0 + bw / 2 + k[0], W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8) {
        window(k[1], 5.2, FLOOR + 3.33);
        paint("glass") translate([-ft(k[1]) / 2, ft(FLOOR + 3.33 + 5.6), 0]) cube([ft(k[1]), ft(1.1), ft(0.08)]);
        window(k[1] - 0.4, 3.2, BELT + 1.4);
    }
    for (s = [0, 1]) translate([s ? x0 + bw + 0.01 : x0 - 0.01, W + BAYD / 2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8) {
        window(1.4, 5.2, FLOOR + 3.33);
        window(1.4, 3.2, BELT + 1.4);
    }
}

// ---- roof: flat panels with shingle courses, fascia and barge boards -------------------------
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.55]) cube([Lr, 0.22, 0.55]);
        for (u = [0, Lr - 0.22]) translate([u, 0, -0.7]) cube([0.22, S, 0.7]);
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimney: brick stack through the town-side slope ----------------------------------------
CHTOP = RIDGE + 2.5;
module chimney() FT() paint("chimney") difference() {
    union() { translate([CHIM[0] - 0.67, CHIM[1] - 0.75, PLATE]) cube([1.33, 1.5, CHTOP - PLATE]);
              translate([CHIM[0] - 0.85, CHIM[1] - 0.93, CHTOP - 0.4]) cube([1.7, 1.86, 0.4]); }
    // cut to sit on the roof slope (town side: roof falls toward y = 0)
    translate([CHIM[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)
        polygon([[-5, -5], [W / 2 + 1, -5], [W / 2 + 1, PLATE + RT + R * (W / 2 + 1) - 0.05],
                 [-5, PLATE + RT + R * (-5) - 0.05]]);
}

// ---- small shed hoods over the freight doors (ESTIMATE, from the 2000 photo) ------------------
HZ = FLOOR + 6.75 + 1.0;
module hood2d() { polygon([[0, 0], [0, 0.5], [2.2, -0.6], [2.2, -1.0]]); bar([0.1, -0.1], [1.6, -1.6], 0.25); }
module hoods() FT() paint("trim") {
    translate([11.7 - 4, W, HZ]) rotate([90, 0, 90]) linear_extrude(8) hood2d();
    translate([12 + 4, 0, HZ]) rotate([90, 0, -90]) linear_extrude(8) hood2d();
}

// ---- name boards on the end walls ------------------------------------------------------------
module boards() for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 3.5, BELT + 0.9, -0.2]) cube([7, 1.2, 0.2]);
    paint("letters") translate([W / 2, BELT + 1.5, -0.3]) 
        linear_extrude(0.12) text("MORTON", size = 0.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// ---- platforms ---------------------------------------------------------------------------------
FPL = [-10, 10, FLOOR - 0.05];                       // freight platform x0, depth, height
TPL = [-10, L + 22, 12, 0.6];                        // track-side platform x0, length, width, height (ESTIMATE)
module freight_platform() FT() paint("platform") difference() {
    union() { translate([FPL[0], 0, 0]) cube([FPL[1], W, FPL[2]]);
              translate([FPL[0] - 3, 6, 0]) for (k = [0 : 2]) translate([k, 0, 0]) cube([3 - k, 12, FPL[2] * (k + 1) / 4]); }  // ramp steps
    for (u = [FPL[0] + 0.5 : 0.5 : -0.2]) translate([u, -1, FPL[2] - 0.05]) cube([0.05, W + 2, 1]);
}
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              for (x = [25.6, 48]) translate([x - 2, W, 0]) cube([4, 1.6, (FLOOR + TPL[3]) / 2]); }   // door steps
    for (y = [W + 0.5 : 0.5 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- the body: four walls, openings, bay, boards ---------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false);
    face(1) wall_painted(L, false);
    face(2) wall_painted(W, true);
    face(3) wall_painted(W, true);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() translate([0, 0, 0]) cube([L, W, 0.5]);
}

module assembled() {
    body(); main_roof(); chimney(); hoods();
    freight_platform(); platform();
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
EH = PLATE + R * W / 2 + 0.2;          // end wall height with gable
// long walls are cut between the end walls (the ends are full width); every panel outside face up
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -0.6, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "end_freight") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-0.7, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "end_waiting") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.3), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.5, W, 0, BAYX[1] - BAYX[0] + 1, BAYD + 1, PLATE); }
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "second_floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.3]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "hoods") FT() paint("trim") for (i = [0, 1]) translate([0, i * 3, 0]) linear_extrude(8) translate([0, 1.8]) hood2d();
    if (PART == "freight_platform") tiles(FPL[1] + 3, W) translate([-ft(FPL[0] - 3), 0, 0]) freight_platform();
    if (PART == "platform") tiles(TPL[1], TPL[2] + 0.1) translate([-ft(TPL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Morton depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
