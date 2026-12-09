// =====================================================================
//  HO SCALE KIT FILE (1:87), stand-alone, made from ../Ellensburg_Depot.scad - edit that file, not this one.
// =====================================================================
//  MILWAUKEE ROAD - ELLENSBURG, WASH. PASSENGER DEPOT (1909)
//  C.M.&P.S. / C.M.&St.P. Coast Division, Kittitas County. Built June-Aug 1909 from a
//  REVERSED set of the Morton Grove, Ill. depot plans (Cascade Rail Foundation tour,
//  milwelectric.org/?p=1336). Stood on W 14th Ave near N Water St, then the west edge of
//  town; gone. The big freight house east of it survives as the CWU Surplus warehouse.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//
//  DRAWN FROM: C.M.&St.P. B&B Dept. drawing A-7517 "Passenger Depot at Morton Grove, Ill.",
//    1 June 1906, J. A. Lindstrand architect = 1919 Album of Depot Plans SHEET 59 (MPL
//    MilwRoad id 6232). Plan dimensions are written on the sheet:
//      baggage room 24 x 20 | smoking room 20 | passage + office (with track-side bay) 16 |
//      general waiting room 30  (main block 66 x 24) | open pavilion 22 x 20  = 112 ft overall
//      toilets in an annex about 18 x 4 ft on the town side behind the passage
//      ridge 21'-4" above grade (section), red-stained shingles, lap siding over a V-joint
//      ceiling-board wainscot, pilasters on pedestals between the openings, paired columns
//      on pedestals at the pavilion corners.
//    MIRRORED for Ellensburg (the album drawing shows the pavilion at the right seen from the
//    track; Ellensburg had it at the left). Checked against the c.1909 Ellensburg photo
//    (CRF Norton collection, Norton-007) and a 1973 Flickr photo of Morton Grove.
//  ESTIMATED (scaled off the sheet, or not shown): eave line 12.5 ft, floor 1.5 ft, roof
//    pitch 6.2/12, eave overhangs (5 ft main, 4.5 ft wings), window, door and pilaster
//    positions (scaled), the town side and the ends (plan only), chimney tops, the bay's roof,
//    colours (Ellensburg photo is black and white: dark body, light trim; roof "red stained
//    shingles" per the drawing). Which compass end had the pavilion is not known.
//  Built with the shared depot builder ../../../_common/rsw_depot.scad (x along the track,
//  x = 0 baggage end, y = 0 town side, track side +y, feet). Seen from the track the
//  pavilion is on the LEFT, as at Ellensburg.
//  SCALE: 29 = G, 48 = O, 87 = HO.   NAME_BOARD = false drops the raised lettering.
//  PART: "all" (assembled, coloured) or a kit part placed for printing (9 Dec 2026):
//    "body" (main block, office bay, toilet annex, pilasters - hollow shell, upright)
//    "baggage" (baggage room shell, upright, open end glues to the main block)
//    "pavilion" (columns, pedestals, beams, ceiling, name boards - printed upside down)
//    "roof_main" (with both chimneys), "roof_baggage", "roof_pavilion" (eave side down)
//    "brackets" (eave brackets, flat), "platform"
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  WALL_MM: shell wall thickness of the hollow body parts.
// =====================================================================
SCALE = 87;
PART = "all";
SECTION = 0;
BED = 240;           // usable print bed, mm
WALL_MM = SCALE >= 80 ? 2.0 : SCALE >= 40 ? 3.0 : 4.0;
// ---- shared depot builder (Stations/_common/rsw_depot.scad), copied in so this kit stands alone ----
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

// ---- end of builder ----
NAME_BOARD = true;

// colours (ESTIMATE: Ellensburg photo tones; roof from the drawing note)
PAINTS_E = [["walls", "#6B3A2A"], ["trim", "#E4DCC8"], ["sash", "#E4DCC8"], ["brick", "#4E2C22"],
            ["roof", "#6A3A30"], ["glass", COL_GLASS], ["doors", "#4A2E1C"], ["foundation", COL_FOUND],
            ["platform", "#8A8070"], ["chimney", COL_BRICK], ["stucco", COL_STUC], ["stone", COL_STONE]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS_E) if (p[0] == n) p[1]][0]) children(); }

FLOOR = 1.5;          // floor and platform top above grade (estimate)
WAIN  = 2.6;          // top of the V-joint wainscot / sill belt above the floor
PLAT_H = 1.3;
RISE  = 0.52;         // 6.2 in 12
EAVE  = 12.5;         // eave line above grade (scaled off the elevation)
OVM = 5; OVW = 4.5;   // eave overhang, main block and wings
PLM = EAVE + OVM * RISE;   // wall plate, main block (builder hangs the eave OV*RISE below it)
PLW = EAVE + OVW * RISE;   // wall plate, baggage wing and pavilion
W  = 24;              // main block width
XB = 24;  XM = 66;    // baggage room length, main block length
XP = XB + XM;         // pavilion starts here (x = 90), 22 ft long
PL = 22;  PW = 20;  PY = (W - PW) / 2;
SOFFIT = EAVE - 0.6;
L  = XP + PL;         // 112 ft

SILL = FLOOR + WAIN + 0.2; WH = 6.2;
// window rows: [x, side, w, h, sill(above grade), block]
// ---- walls (builder; roofs kind 5 = drawn below so the kit can print them apart) ----
module walls() depot(blocks = [[XB, XM, 0, W, PLM, RISE, 5, OVM, 0],              // 0 main block
                [0, XB, PY, PW, PLW, RISE, 5, OVW, 0],             // 1 baggage room
                [44.2, 18, -4.3, 4.4, 10.5, 0.5, 0, 0.4, 0]],      // 2 toilet annex, town side
      wins = concat(
          // track side: smoking room, waiting room (triple group)
          [[19.8, 1, 4, WH, SILL, 1], [XB + 5.4, 1, 4, WH, SILL],
           [XB + 52.3, 1, 3, WH, SILL], [XB + 56.5, 1, 4.2, WH, SILL], [XB + 60.7, 1, 3, WH, SILL]],
          // town side
          [[XB + 6, 0, 4, WH, SILL], [XB + 12, 0, 4, WH, SILL],
           [XB + 52, 0, 3, WH, SILL], [XB + 55.5, 0, 3, WH, SILL], [XB + 59, 0, 3, WH, SILL]],
          // pavilion end wall of the waiting room (side 3, x = y)
          [[5.5, 3, 3.6, WH, SILL], [18.5, 3, 3.6, WH, SILL]],
          // toilet annex, town face: two high sash
          [[49, 0, 2.2, 2.2, 7.6, 2], [57, 0, 2.2, 2.2, 7.6, 2]],
          // baggage room: high sash on the end and both sides
          [[10, 2, 3, 3.2, 6.8, 1], [20, 0, 3, 3.2, 6.8, 1]]),
      doors = [[XB + 15, 1, 5.4, 7.6, 1], [XB + 42, 1, 5.2, 7.6, 1],          // smoking, waiting (double, transom)
               [12, 3, 3.5, 7.6, 0],                                             // waiting room to the pavilion
               [12.9, 1, 6, 8, 1, 1], [12.5, 0, 6, 8, 1, 1]],                    // baggage room, both sides
      bays = [], chims = [], plat = 0);

// ---- office bay, track side, between the doors: 15 ft wide, 4.5 deep, under the eave ----
BAYX = XB + 28.6; BAYW = 15; BAYD = 4.5; BAYF = 7.5;     // BAYF front face width
module bay_e() {
    pts = [[-BAYW / 2, 0], [BAYW / 2, 0], [BAYF / 2, BAYD], [-BAYF / 2, BAYD]];
    P = [for (q = pts) [ft(q[0]), ft(q[1])]];
    paint("walls") translate([ft(BAYX), ft(W), ft(0.5)]) linear_extrude(ft(SOFFIT - 0.5)) polygon(P);
    paint("brick") translate([ft(BAYX), ft(W), ft(0.5)]) linear_extrude(ft(FLOOR + WAIN - 0.6)) offset(delta = ft(0.12)) polygon(P);
    paint("trim") translate([ft(BAYX), ft(W), ft(FLOOR + WAIN - 0.2)]) linear_extrude(ft(0.35)) offset(delta = ft(0.2)) polygon(P);
    sl = norm([BAYW / 2 - BAYF / 2, BAYD]); ang = atan2(BAYD, BAYW / 2 - BAYF / 2);
    translate([ft(BAYX), ft(W + BAYD) + 0.02, 0]) rotate([90, 0, 180]) window(4.3, WH, SILL);
    for (k = [-1, 1]) translate([ft(BAYX + k * (BAYW + BAYF) / 4), ft(W + BAYD / 2), 0])
        rotate([0, 0, -k * ang]) translate([0, 0.02, 0]) rotate([90, 0, 180]) window(sl - 2.2, WH, SILL);
}
module bay_roof() paint("roof") translate([ft(BAYX), ft(W), ft(SOFFIT)]) linear_extrude(ft(0.5))
    offset(delta = ft(0.4)) polygon([for (q = [[-BAYW / 2, 0], [BAYW / 2, 0], [BAYF / 2, BAYD], [-BAYF / 2, BAYD]]) [ft(q[0]), ft(q[1])]]);

// ---- dark V-joint wainscot under the builder's light sill belt (body, wing, annex) ----
module wainscot(x0, l, y0, w) paint("brick") difference() {
    fbox(x0 - 0.12, y0 - 0.12, 0.5, l + 0.24, w + 0.24, FLOOR + WAIN - 0.7);
    fbox(x0 + 0.1, y0 + 0.1, 0, l - 0.2, w - 0.2, 6);
}


// ---- pilasters on pedestals along the main block (scaled off the elevation) ----
module pedestal(x, y, sx = 1.8, sy = 1.8, h = FLOOR + WAIN - 0.3) {
    paint("brick") fbox(x - sx / 2, y - sy / 2, 0, sx, sy, h);
    paint("trim") { fbox(x - sx / 2 - 0.15, y - sy / 2 - 0.15, h - 0.3, sx + 0.3, sy + 0.3, 0.3);
                    fbox(x - sx / 2 - 0.1, y - sy / 2 - 0.1, 0, sx + 0.2, sy + 0.2, 0.3); }
}
module pilaster(x, side) {
    y = side ? W + 0.45 : -0.45;
    pedestal(x, y, 1.6, 1.0);
    paint("trim") { fbox(x - 0.45, y - 0.35, FLOOR + WAIN - 0.3, 0.9, 0.7, SOFFIT - 1.0 - FLOOR - WAIN + 0.3);
                    fbox(x - 0.7, y - 0.5, SOFFIT - 1.0, 1.4, 1.0, 0.45); }          // capital
}
module pilasters() {
    for (x = [XB + 9.7, XB + 19.4, XB + 37, XB + 47, XB + XM - 0.4]) pilaster(x, 1);
    for (x = [XB + 0.4, XB + 20, XB + 38, XB + XM - 0.4]) pilaster(x, 0);
}
module body_all() { walls(); bay_e(); wainscot(XB, XM, 0, W); wainscot(0, XB, PY, PW); wainscot(44.2, 18, -4.3, 4.4); pilasters(); }

// ---- open pavilion: paired columns on pedestals at the four corners, beam, ceiling ----
module column_pair(x, y) {
    pedestal(x, y, 2.6, 2.6, FLOOR + 3.0);
    for (k = [-1, 1]) paint("trim") {
        fbox(x - 0.35 + k * 0.6, y - 0.35 + k * 0.6, FLOOR + 3.0, 0.7, 0.7, SOFFIT - 1.4 - FLOOR - 3.0);
        fbox(x - 0.5 + k * 0.6, y - 0.5 + k * 0.6, SOFFIT - 1.65, 1.0, 1.0, 0.35);
    }
}
CX0 = XP + 2.0; CX1 = L - 1.4;     // inner pair clears the waiting-room end wall (kit joint)
module pavilion() {
    for (x = [CX0, CX1], y = [PY + 1.4, PY + PW - 1.4]) column_pair(x, y);
    paint("trim") {
        for (y = [PY + 1.4, PY + PW - 1.4]) fbox(XP + 0.6, y - 0.5, SOFFIT - 1.4, PL - 1.5, 1.0, 1.4);   // side beams
        fbox(CX1 - 0.5, PY + 0.9, SOFFIT - 1.4, 1.0, PW - 1.8, 1.4);                                 // end beam
        fbox(XP + 0.6, PY, SOFFIT - 0.2, PL - 0.6, PW, 0.2);                                         // V-joint ceiling
    }
    name_boards();
}
module roof_pav_raw() roof(XP, PL, PY, PW, PLW, RISE, 0, OVW);
// name boards: track side and outer end of the pavilion
module name_board(len) {
    paint("trim") cube([ft(len), ft(0.15), ft(1.1)]);
    if (NAME_BOARD) paint("doors") translate([ft(len / 2), 0, ft(0.55)]) rotate([90, 0, 0])
        linear_extrude(ft(0.12)) text("ELLENSBURG", size = ft(0.7), halign = "center", valign = "center",
                                       font = "Liberation Sans:style=Bold");
}
module name_boards() {
    translate([ft(XP + 4.5 + 12), ft(PY + PW - 0.85), ft(SOFFIT - 1.3)]) rotate([0, 0, 180]) name_board(12);
    translate([ft(CX1 + 0.65), ft(PY + PW / 2 - 6), ft(SOFFIT - 1.3)]) rotate([0, 0, 90]) name_board(12);
}

// ---- chimneys: two through the main roof (scaled off the elevation; cement caps) ----
module chimneys(z0 = 6) {
    for (x = [23, 58]) paint("chimney") {
        fbox(x - 1, W / 2 - 1, z0, 2, 2, 24 - z0);
        fbox(x - 1.25, W / 2 - 1.25, 23.5, 2.5, 2.5, 0.6);
    }
    paint("trim") for (x = [23, 58]) fbox(x - 1.15, W / 2 - 1.15, 24.1, 2.3, 2.3, 0.35);
}

// ---- plank platform round the depot (wider on the track side) ----
PLAT = [-10, -10, L + 22, W + 24];      // x0, y0, length, width
module platform() {
    paint("platform") fbox(PLAT[0], PLAT[1], 0, PLAT[2], PLAT[3], PLAT_H);
    paint("foundation") fbox(PLAT[0] - 0.3, PLAT[1] - 0.3, 0, PLAT[2] + 0.6, PLAT[3] + 0.6, 0.3);
}

// ---- roofs: three hips; the wing roofs are trimmed where they run into the main roof ----
module roof_main_raw() roof(XB, XM, 0, W, PLM, RISE, 0, OVM);
module roof_bag_raw()  roof(0, XB, PY, PW, PLW, RISE, 0, OVW);
module roof_main_part() {
    roof_main_raw(); bay_roof();
    intersection() { chimneys(); fbox(-50, -50, SOFFIT, 300, 300, 50); }
}
module roof_bag_part() difference() { roof_bag_raw(); roof_main_raw(); chimneys(0); }
module roof_pav_part() difference() { roof_pav_raw(); roof_main_raw(); }

// ---- eave brackets (the builder's shape), hung from the soffit ----
module bracket2d(d, h) polygon([[0, 0], [0, ft(h + 0.05)], [ft(d), ft(h + 0.05)], [ft(d), ft(h - 0.3)], [ft(0.35), ft(0.2)]]);
BRH = 1.6;
// [x or y, which wall, reach]: wall 0 town, 1 track, 2 west end of the baggage room
BRK = concat(
    [for (x = [XB + 2 : 6 : XB + XM - 1]) [x, 0, OVM * 0.8, 0]],
    [for (x = [XB + 2 : 6 : XB + XM - 1]) if (abs(x - BAYX) > BAYW / 2 + 0.6) [x, 1, OVM * 0.8, 0]],
    [for (x = [2 : 6 : XB - 1], s = [0, 1]) [x, s, OVW * 0.8, 1]],
    [for (y = [PY + 2 : 6 : PY + PW - 1]) [y, 2, OVW * 0.8, 1]]);
module brackets() paint("trim") for (b = BRK) {
    yw = b[3] == 0 ? (b[1] ? W : 0) : (b[1] ? PY + PW : PY);
    if (b[1] < 2) translate([ft(b[0]), ft(yw), ft(SOFFIT - BRH)]) rotate([0, 0, b[1] ? 0 : 180])
        rotate([90, 0, 90]) linear_extrude(ft(0.3), center = true) bracket2d(b[2], BRH);
    else translate([0, ft(b[0]), ft(SOFFIT - BRH)]) rotate([0, 0, 90])
        rotate([90, 0, 90]) linear_extrude(ft(0.3), center = true) bracket2d(b[2], BRH);
}

module assembled() {
    body_all(); pavilion(); brackets(); chimneys();
    roof_main_raw(); roof_bag_raw(); roof_pav_raw(); bay_roof();
    platform();
}

// ---- kit -----------------------------------------------------------------------------------
T = WALL_MM * SCALE / 304.8;            // shell wall thickness in feet
module cavities() {
    fbox(XB + T, T, PLAT_H - 1, XM - 2 * T, W - 2 * T, 30);                          // main block
    fbox(44.2 + T, -4.3 + T, PLAT_H - 1, 18 - 2 * T, 4.4, 10.5 - T - PLAT_H + 1);       // toilet annex
    fbox(T, PY + T, PLAT_H - 1, XB - T, PW - 2 * T, 30);                              // baggage room (open east end)
}
BAGBOX = [-5, PY - 1.3, XB + 5, PW + 2.6];
module body_shell() difference() {
    intersection() { body_all(); fbox(-20, -20, PLAT_H, 200, 100, SOFFIT - PLAT_H); }
    cavities();
}
// cut a part (placed in mm) into pieces no bigger than BED; bbox x0, y0, ex, ey in feet
module tiles(x0, y0, ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall, pieces ",
             round(ft(ex) / nx), " x ", round(ft(ey) / ny), " mm"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    translate([-ft(x0), -ft(y0), 0]) children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), -1]) cube([ft(ex / nx), ft(ey / ny), 2000]);
                }
    }
}
module kit() {
    if (PART == "body") tiles(23, -4.8, 68.2, 33.8) translate([0, 0, -ft(PLAT_H)])
        difference() { body_shell(); fbox(BAGBOX[0], BAGBOX[1], -1, BAGBOX[2], BAGBOX[3], 50); }
    if (PART == "baggage") tiles(-0.8, BAGBOX[1], XB + 0.8, BAGBOX[3]) translate([0, 0, -ft(PLAT_H)])
        intersection() { body_shell(); fbox(BAGBOX[0], BAGBOX[1], -1, BAGBOX[2], BAGBOX[3], 50); }
    if (PART == "pavilion") tiles(XP, -(PY + PW + 0.3), PL + 0.3, PW + 0.6)
        translate([0, 0, ft(SOFFIT)]) rotate([180, 0, 0])
            intersection() { pavilion(); fbox(XP, -5, PLAT_H, 40, 40, SOFFIT - PLAT_H); }
    if (PART == "roof_main") tiles(XB - OVM - 0.2, -OVM - 0.2, XM + 2 * OVM + 0.4, W + 2 * OVM + 0.4)
        translate([0, 0, -ft(SOFFIT)]) roof_main_part();
    if (PART == "roof_baggage") tiles(-OVW - 0.2, PY - OVW - 0.2, XB + OVW + 0.4, PW + 2 * OVW + 0.4)
        translate([0, 0, -ft(SOFFIT)]) roof_bag_part();
    if (PART == "roof_pavilion") tiles(XP - 0.2, PY - OVW - 0.2, PL + OVW + 0.4, PW + 2 * OVW + 0.4)
        translate([0, 0, -ft(SOFFIT)]) roof_pav_part();
    if (PART == "brackets") let (pitch = ft(OVM * 0.8 + 0.8), nrow = max(1, floor(BED / pitch)))
        paint("trim") for (i = [0 : len(BRK) - 1])
            translate([(i % nrow) * pitch, floor(i / nrow) * ft(BRH + 0.8), 0]) linear_extrude(ft(0.3)) bracket2d(BRK[i][2], BRH);
    if (PART == "platform") tiles(PLAT[0] - 0.3, PLAT[1] - 0.3, PLAT[2] + 0.6, PLAT[3] + 0.6) platform();
}

if (PART == "all") assembled(); else kit();
