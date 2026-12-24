// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Sumner_Depot.scad
//  MILWAUKEE ROAD - SUMNER, WASH. DEPOT (C.M.&P.S. about 1909-10, gone)
//  One-storey frame combination depot (freight room, agent's office with a squared
//  operator's bay, waiting room) on the Milwaukee's Tacoma - Seattle line through the
//  Stuck / White River valley, later the joint UP / Milwaukee main. Electrified (trolley
//  wire in the Ainsworth photo). Still standing Nov 1978; site now paved parking near
//  47.2043, -122.2481 (Google Earth / Esri 2025). Rib Side Works, Dec 2026. Replaces the
//  nightly first-shape model (Sumner_Depot folder, 19 Dec 2026).
//
//  KNOWN (photos only - no drawing: MPL MilwRoad has nothing for Sumner WA)
//   - Bill Edgar, 25 Nov 1978 (railpictures.net 612133): plain gable roof, ridge along the
//     track, slope about 0.47 (5.6 in 12), wide eaves with knee braces, tall brick chimney near
//     the ridge a few feet in from the near (east) end, a thin stovepipe farther along, "SUMNER"
//     board on the end wall just under the plate, two tall double-hung windows in that end,
//     a belt line at the window heads and one under the sills, door, bay and windows on the
//     track side under the eave. Pale grey-green in fog.
//   - Ainsworth collection WWAMP2440 (Cascade Rail Foundation, undated, electrified years):
//     the same depot from the west, white gable end over dark walls, chimney toward the far
//     end; water tank on a timber tower and board sheds west of it (see Sumner_Yard.scad).
//   - Company history: a "combination freight and passenger depot" at Sumner (1909-10).
//  ESTIMATE (to check)
//   - body 60 x 24 ft (width from a person and the windows, length from the Ainsworth view),
//     floor 1.75 ft, plate 12 ft above the floor, eaves 3.5 ft, rakes 2 ft, every opening
//     place and size, bay 10 x 2.5 ft, rooms (freight 22, office 12, waiting 26 ft).
//   - ERA 1 (1910s-1950s) colours = Milwaukee standard light gray / dark gray with white
//     gables (the Ainsworth print shows light gables over darker walls).
//     ERA 2 = 1978: pale grey-green all over, white trim, dark roof.
//
//  x along the track, x = 0 WEST (freight) end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_freight", "end_waiting", "bay", "floor",
//    "roof" (print 2, lifts off), "chimney", "stovepipe", "platform", "dock" (freight dock at the west end),
//    "interior" (floor, partitions and furniture; use it instead of "floor").
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roof and chimney off, 2 = also cut every wall at 7.5 ft above the floor.
//    INTERIOR LAYOUT IS AN ESTIMATE (usual Milwaukee combination depot): plaster and beadboard walls,
//    11 ft ceiling, wood floor.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 1;
INTERIOR = 1;
CUT     = 0;
COL_WAIN   = ERA == 2 ? "#AEB7A6" : "#55585A";   // wainscot (below the sill belt)
COL_GABLE  = ERA == 2 ? "#AEB7A6" : "#E6E3DA";   // gables
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
COL_LINING = "#D8CCA6";  COL_FLOOR = "#9C7A52";  COL_FURN = "#6B4A2E";  COL_IRON = "#2B2B2B";   // interior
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


COL_BODY   = ERA == 2 ? "#AEB7A6" : "#BDBDB6";
COL_TRIM   = ERA == 2 ? "#E8E6DE" : "#55585A";
COL_SASH   = ERA == 2 ? "#E8E6DE" : "#55585A";
COL_ROOF   = "#4B4946";
COL_DOOR   = ERA == 2 ? "#7C8577" : "#55585A";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["gable", COL_GABLE], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON]];

L = 60;  W = 24;  TW = 0.5;            // outside length, width, wall thickness (ESTIMATE)
FLOOR = 1.75;                          // floor above grade (ESTIMATE)
WAINT = FLOOR + 3.0;                   // sill belt = top of the wainscot
PLATE = FLOOR + 12;                    // wall plate (ESTIMATE)
R = 5.6 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 3.5;  RAKE = 2;
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
BAYX = [23.5, 32.5];  BAYD = 2.5;         // squared operator's bay, track side (office)
CHIM = [L - 7, 13.2];                  // waiting-room chimney near the ridge, east end
PIPE = [26, 10.5];                     // thin stovepipe (freight room / office)
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)
MUN = max(0.1, 0.3 * SCALE / 304.8);         // window muntin, ft (at least 0.3 mm)

// ---- openings: [x, side, w, h, sill, pair]  side 0 town, 1 track, 2 freight (west) end (x = y), 3 waiting (east) end
SW = 2.8;  SH = 6.4;
WINS = [
    [16, 0, 2.6, 2.4, FLOOR + 5.8, 0], [28, 0, SW, SH, WAINT, 0], [46, 0, SW, SH, WAINT, 0], [55, 0, SW, SH, WAINT, 0],  // town
    [16, 1, 2.6, 2.4, FLOOR + 5.8, 0], [46, 1, SW, SH, WAINT, 0], [55, 1, SW, SH, WAINT, 0],                           // track
    [7, 3, SW, SH, WAINT, 0], [17, 3, SW, SH, WAINT, 0]];                                                              // waiting end
// doors: [x, side, w, h, type]  type 0 passenger with transom, 3 double board freight door
DOORS = [[8, 0, 6, 8, 3], [8, 1, 6, 8, 3], [W / 2, 2, 5, 7.5, 3], [38.5, 1, 3, 7.25, 0], [38.5, 0, 3, 7.25, 0]];

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()

// ---- windows (6 over 6) and doors, drawn in the x-z plane, z outward (as rsw_depot) -------------
module win6(w, h, sill) {
    translate([-ft(w) / 2, ft(sill), 0]) {
        paint("glass") cube([ft(w), ft(h), ft(0.06)]);
        paint("sash") {
            translate([-ft(0.4), -ft(0.4), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.4)]);            // sill
            translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.55), ft(0.3)]);              // head
            for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h), ft(0.25)]); // casing
            translate([0, ft(h) / 2 - ft(0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]);            // meeting rail
            for (k = [1, 2]) translate([ft(w * k / 3 - MUN / 2), 0, 0]) cube([ft(MUN), ft(h), ft(0.12)]);
            for (k = [1, 3]) translate([0, ft(h * k / 4 - MUN / 2), 0]) cube([ft(w), ft(MUN), ft(0.12)]);
        }
    }
}
module win_any(w, h, sill, pair) {
    if (pair) for (s = [-1, 1]) translate([s * ft(w / 2 + 0.3), 0, 0]) win6(w, h, sill);
    else win6(w, h, sill);
}
module board_door(w, h) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") difference() {
        cube([ft(w), ft(h), ft(0.2)]);
        for (u = [0.5 : 0.5 : w - 0.2]) translate([ft(u) - ft(0.03), -1, ft(0.2) - ft(GROOVE)]) cube([ft(0.06), ft(h) + 2, 1]);
    }
    paint("trim") {
        for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h + 0.4), ft(0.3)]);
        translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.35)]);
        translate([ft(w) / 2 - ft(0.07), 0, 0]) cube([ft(0.14), ft(h), ft(0.3)]);
        for (v = [0.8, h / 2, h - 1]) translate([0, ft(v), 0]) cube([ft(w), ft(0.45), ft(0.28)]);  // ledges
    }
}
module any_door(w, h, type) { if (type == 3) board_door(w, h); else door(w, h, type); }

// ---- wall slabs, wall frame: u along the wall, v up, outside face at w = 0, inside +w ---------
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) difference() {
    linear_extrude(TW) wall_shape(len, gable);
    for (v = [0.5 + 0.33 : 0.33 : PLATE - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);   // lap siding
    if (gable) for (u = [0.5 : 0.5 : len - 0.2]) translate([u, PLATE + 0.6, -0.01]) cube([0.04, 20, GROOVE]);  // board joints
}
function rake_v(len, u) = PLATE + R * min(u, len - u);      // underside of the roof over the wall at u
// knee brace: post on the wall, strut out to the roof, top arm under the roof; vtop = underside
module knee(u, vtop, reach, slope = 0) {
    hull() { translate([u - 0.13, vtop - 2.6, -0.3]) cube([0.26, 2.6 - 0.05, 0.3]); }
    hull() { translate([u - 0.13, vtop - 2.2, -0.45]) cube([0.26, 0.3, 0.2]);
             translate([u - 0.13, vtop - slope * reach - 0.45, -reach + 0.15]) cube([0.26, 0.3, 0.2]); }
    hull() { translate([u - 0.13, vtop - 0.35, -0.3]) cube([0.26, 0.3, 0.3]);                     // top arm under the roof
             translate([u - 0.13, vtop - slope * reach - 0.35, -reach]) cube([0.26, 0.3, 0.3]); }
}
module wall_painted(len, gable, braces = []) {
    paint("wainscot") intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, WAINT, 3]); }
    paint("walls")    intersection() { wall_slab(len, gable); translate([-1, WAINT, -1]) cube([len + 2, PLATE - WAINT, 3]); }
    if (gable) paint("gable") {
        intersection() { wall_slab(len, true); translate([-1, PLATE, -1]) cube([len + 2, 40, 3]); }
        intersection() {                                      // battens
            for (u = [0.5 : 1.0 : len - 0.2]) translate([u - 0.1, PLATE, -GROOVE]) cube([0.2, 40, GROOVE + 0.01]);
            translate([0, 0, -1]) linear_extrude(2) polygon([[0, PLATE], [len, PLATE], [len / 2, PLATE + R * len / 2 - 0.1]]);
        }
    }
    paint("trim") {
        translate([-0.1, WAINT - 0.3, -0.2]) cube([len + 0.2, 0.3, 0.2]);           // wainscot cap
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);                // water table
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, PLATE - 0.5, 0.15]);   // corner boards
        if (gable) {
            translate([-0.1, PLATE - 0.2, -0.35]) cube([len + 0.2, 0.75, 0.35]);    // skirt at the gable base
            for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])   // rake board on the wall
                rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
            translate([len / 2 - 0.6, PLATE + R * len / 2 - 4.6, -0.2]) cube([1.2, 1.7, 0.2]);   // vent (ESTIMATE)
        } else translate([-0.1, PLATE - 0.75, -0.15]) cube([len + 0.2, 0.75, 0.15]);   // frieze under the eave
        for (b = braces) knee(b, gable ? rake_v(len, b) - 0.05 : PLATE - 0.08, gable ? RAKE - 0.3 : OV - 0.4, gable ? 0 : R);
    }
}
// place a wall-frame child on a face (outside at the face)
module face(side) {
    if (side == 0) FT() translate([0, 0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
GBR = [1.0, 6.2, 9.4, W - 9.4, W - 6.2, W - 1.0];           // knee braces under each rake
LBR_TOWN  = [1.0, 12.0, 21.5, 33.5, 43.0, 51.0, L - 1.0];              // knee braces along the town eave
LBR_TRACK = [L - 1.0, L - 10.0, L - 21.5, L - 34.5, L - 43.0, L - 52.0, 1.0];   // track eave (u runs from x = L), clear of the bay

// ---- bay: squared, one storey, roofed by the main eave ---------------------------------------
BAYH = PLATE - R * BAYD - 0.15;                             // top of the bay under the eave
module bay_body() FT() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    paint("wainscot") difference() {
        translate([x0, W - 0.01, 0.5]) cube([bw, BAYD, WAINT - 0.5]);
        for (v = [0.5 + 0.33 : 0.33 : WAINT - 0.2]) translate([x0 - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
    }
    paint("walls") translate([x0, W - 0.01, WAINT]) cube([bw, BAYD, BAYH - WAINT]);
    paint("trim") {
        translate([x0 - 0.15, W, WAINT - 0.3]) cube([bw + 0.3, BAYD + 0.2, 0.3]);
        translate([x0 - 0.15, W, 0.5]) cube([bw + 0.3, BAYD + 0.15, 0.5]);
        translate([x0 - 0.15, W, BAYH - 0.75]) cube([bw + 0.3, BAYD + 0.15, 0.75]);
        for (u = [x0 - 0.15, x0 + bw - 0.25]) translate([u, W + BAYD - 0.25, 0.5]) cube([0.4, 0.4, BAYH - 0.5]);
    }
    for (k = [-3.2, 0, 3.2]) translate([x0 + bw / 2 + k, W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        win6(2.6, SH, WAINT);
    for (s = [0, 1]) translate([s ? x0 + bw + 0.01 : x0 - 0.01, W + BAYD / 2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8)
        win6(1.1, SH, WAINT);
}

// ---- roof: flat panels with shingle courses, fascia, barge boards and rafter tails ------------
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;  OVS = OV / cos(A);
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.15, -0.5]) cube([Lr, 0.15, 0.5]);                                   // fascia
        for (u = [0, Lr - 0.22]) translate([u, 0, -0.6]) cube([0.22, S, 0.6]);                // barge boards
        for (u = [RAKE + 0.1 : 2 : Lr - RAKE]) translate([u, S - OVS, -0.45]) cube([0.17, OVS - 0.1, 0.45]);  // rafter tails
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimney: brick stack through the town-side slope (ESTIMATE place) -----------------------
CHTOP = RIDGE + 2.0;
module chimney() FT() paint("chimney") difference() {
    union() { translate([CHIM[0] - 0.67, CHIM[1] - 0.75, PLATE]) cube([1.33, 1.5, CHTOP - PLATE]);
              translate([CHIM[0] - 0.85, CHIM[1] - 0.93, CHTOP - 0.4]) cube([1.7, 1.86, 0.4]); }
    translate([CHIM[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)
        polygon([[-5, -5], [W / 2 + 1, -5], [W / 2 + 1, PLATE + RT + R * (W / 2 + 1) - 0.05],
                 [-5, PLATE + RT + R * (-5) - 0.05]]);
}

// ---- name boards on the end walls ------------------------------------------------------------
module boards() for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 3.3, PLATE - 1.9, -0.25]) cube([6.6, 1.25, 0.25]);
    paint("letters") translate([W / 2, PLATE - 1.27, -0.35])
        linear_extrude(0.12) text("SUMNER", size = 0.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// ---- track platform (ESTIMATE) ---------------------------------------------------------------
TPL = [0, L + 10, 12, 0.6];                          // x0, length, width, height
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              for (x = [8, 38.5]) translate([x - 2.5, W, 0]) cube([5, 1.6, (FLOOR + TPL[3]) / 2]); }   // door steps
    for (y = [W + 0.5 : 0.5 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- freight dock at the west end, floor height (ESTIMATE; low platform in the Ainsworth view)
DK = [12, W + 2];                                    // length (out from the end wall), width
module dock() FT() {
    paint("platform") difference() {
        translate([-DK[0], -1, FLOOR - 0.35]) cube([DK[0] + 0.01, DK[1], 0.35]);
        for (x = [-DK[0] + 0.5 : 0.5 : -0.2]) translate([x, -2, FLOOR - 0.04]) cube([0.04, DK[1] + 2, 1]);
    }
    paint("trim") {
        for (x = [-DK[0] + 0.3, -DK[0] / 2, -0.6], y = [-0.8, W / 2 - 0.15, W + 0.6]) translate([x, y, 0]) cube([0.3, 0.3, FLOOR - 0.35]);
        for (y = [-1, W + 0.7]) translate([-DK[0], y, FLOOR - 1.0]) cube([DK[0], 0.3, 0.65]);   // stringers
        translate([-DK[0], -1, FLOOR - 1.0]) cube([0.3, DK[1], 0.65]);
    }
}
// ---- thin stovepipe through the town slope (office stove) ---------------------------------------
PIPEH = 4.5;                                         // above the roof surface
function roof_z(y) = PLATE + RT + R * (W / 2 - abs(y - W / 2));
module stovepipe() FT() paint("iron") {
    translate([PIPE[0], PIPE[1], roof_z(PIPE[1]) - 0.6]) { cylinder(r = 0.3, h = PIPEH + 0.6, $fn = 16);
        translate([0, 0, PIPEH + 0.6]) cylinder(r1 = 0.55, r2 = 0.2, h = 0.5, $fn = 16); }
}

// ---- the body ----------------------------------------------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false, LBR_TOWN);
    face(1) wall_painted(L, false, LBR_TRACK);
    face(2) wall_painted(W, true, GBR);
    face(3) wall_painted(W, true, GBR);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) win_any(o[2], o[3], o[4], o[5]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) any_door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}
module assembled() {
    if (CUT == 2) intersection() { union() { body(); interior(); } fbox(-30, -30, -1, L + 60, W + 60, FLOOR + 7.5); }
    else { body(); interior(); }
    if (CUT == 0) { main_roof(); chimney(); stovepipe(); }
    platform(); dock();
}

// ---- interior (ESTIMATE layout, see the header) ----------------------------------------------
CEIL = FLOOR + 11;                     // ceiling
PX = [22, 34];                         // partitions: freight room | office | waiting room
PT = 0.4;                              // partition thickness
// inside lining of the outside walls with the window and door openings shown as glass / doors
function opens(side) = concat(
    [for (o = WINS) if (o[1] == side) for (k = o[5] ? [-1, 1] : [0]) [o[0] + k * (o[2] / 2 + 0.3), o[2], o[3], o[4], 0]],
    [for (o = DOORS) if (o[1] == side) [o[0], o[2], o[3], FLOOR, 1]]);
function ucoord(side, x) = side == 1 ? L - x : side == 2 ? W - x : x;
module lining(side, len) face(side) {
    paint("lining") difference() {
        translate([TW, FLOOR, TW]) cube([len - 2 * TW, CEIL - FLOOR, 0.06]);
        for (o = opens(side)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW - 0.1]) cube([o[1], o[2], 0.3]);
        if (side == 1) translate([L - BAYX[1] + 0.6, WAINT, TW - 0.1]) cube([BAYX[1] - BAYX[0] - 1.2, SH, 0.3]);   // bay opening
    }
    for (o = opens(side)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW + 0.02]) {
        if (o[4] == 0) { paint("glass") cube([o[1], o[2], 0.04]);
                         paint("sash") { translate([0, o[2] / 2 - 0.08, 0]) cube([o[1], 0.16, 0.12]);
                                         for (u = [-0.3, o[1]]) translate([u, -0.3, 0]) cube([0.3, o[2] + 0.6, 0.12]);
                                         translate([-0.3, -0.35, 0]) cube([o[1] + 0.6, 0.35, 0.3]); } }    // stool
        else paint("doors") cube([o[1], o[2], 0.12]);
    }
    if (side == 1) translate([L - BAYX[1] + 0.6, WAINT, TW + 0.02]) paint("glass") cube([BAYX[1] - BAYX[0] - 1.2, SH, 0.04]);
}
module linings() { lining(0, L); lining(1, L); lining(2, W); lining(3, W); }

module partition(x, doory, tw) {     // tw = ticket window y (0 = none)
    paint("lining") difference() {
        translate([x - PT / 2, TW, FLOOR]) cube([PT, W - 2 * TW, CEIL - FLOOR]);
        translate([x - 1, doory - 1.5, FLOOR - 0.1]) cube([2, 3, 7.1]);
        if (tw) translate([x - 1, tw - 1.2, FLOOR + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        for (s = [-1, 1]) translate([x + s * (PT / 2 + 0.05) - 0.05, doory - 1.8, FLOOR]) cube([0.1, 0.3, 7.3]);   // door casing
        translate([x - PT / 2 - 0.1, doory - 1.8, FLOOR + 7]) cube([PT + 0.2, 3.6, 0.3]);
        translate([x - PT / 2 - 0.1, TW, FLOOR]) cube([PT + 0.2, W - 2 * TW, 0.5]);                                // baseboard
        if (tw) { translate([x - 1.2, tw - 1.5, FLOOR + 3.4]) cube([2.4, 3, 0.2]);                                 // ticket shelf
                  for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, tw + k - 0.04, FLOOR + 3.6]) cube([0.1, 0.08, 2.4]); }  // grille
    }
}
module wall_bench(x0, y0, len, dir) {   // dir: 0 back toward -y, 1 back toward +y, 2 back toward +x
    paint("furniture") rotate_about(x0, y0, dir == 2 ? 90 : dir == 1 ? 180 : 0) {
        translate([x0, y0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
        translate([x0, y0, FLOOR + 1.55]) cube([len, 0.15, 1.6]);
        for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, FLOOR]) cube([0.2, 1.6, 1.4]);
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();   // feet (inside FT)
module stove(x, y) paint("iron") {
    translate([x, y, FLOOR]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        cylinder(r = 0.22, h = CEIL - FLOOR, $fn = 12); }
    translate([x - 1.6, y - 1.6, FLOOR]) cube([3.2, 3.2, 0.06]);                     // stove board
}
module interior_fit() FT() {
    paint("floor") difference() {                                                    // floor, plank lines
        translate([TW + 0.01, TW + 0.01, 0.5]) cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, FLOOR - 0.5]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        translate([TW + 0.6, TW + 0.6, 0]) cube([L - 2 * TW - 1.2, W - 2 * TW - 1.2, FLOOR - 0.4]);   // hollow underneath
    }
    partition(PX[0], 7, 0);
    partition(PX[1], 7, 17.5);
    // waiting room: wall benches, a double bench, stove at the chimney
    wall_bench(41, TW + 0.05, 4, 0);  wall_bench(47.5, TW + 0.05, 6, 0);
    wall_bench(L - TW - 0.05, TW + 2, 8.5, 2);  wall_bench(L - TW - 0.05, 14.5, 6, 2);
    wall_bench(52.5, W - TW - 0.05, 4.5, 1);  wall_bench(44.5, W - TW - 0.05, 3.5, 1);
    paint("furniture") translate([41, 12.2, FLOOR]) { cube([7, 0.2, 3.1]); translate([0, -1.6, 1.4]) cube([7, 3.4, 0.15]);
        for (u = [0, 3.4, 6.8]) translate([u, -1.6, 0]) cube([0.2, 3.4, 1.4]); }
    stove(CHIM[0], CHIM[1]);
    // office: telegraph table across the bay, agent's desk under the town window, safe, ticket case
    paint("furniture") {
        translate([BAYX[0] + 0.6, W - TW - 2.4, FLOOR + 2.5]) cube([BAYX[1] - BAYX[0] - 1.2, 2.4, 0.15]);
        for (u = [BAYX[0] + 0.7, BAYX[1] - 0.9]) translate([u, W - TW - 2.3, FLOOR]) cube([0.2, 2.2, 2.5]);
        translate([26, TW + 0.1, FLOOR]) { cube([4.6, 2.6, 2.5]); translate([0, 0, 2.5]) cube([4.6, 2.6, 0.12]); }
        translate([28.3, 3.6, FLOOR]) { cube([1.4, 1.4, 1.5]); translate([0, -0.1, 1.5]) cube([1.4, 0.15, 1.5]); }   // chair
        translate([PX[1] - PT / 2 - 2.2, 12.5, FLOOR]) cube([2.2, 3.6, 3.4]);                                        // ticket case
        translate([PX[1] - PT / 2 - 1.6, 12.7, FLOOR + 3.4]) cube([1.6, 3.2, 2.6]);
        translate([BAYX[0] + 3, W - TW - 4.2, FLOOR]) { cube([1.3, 1.3, 1.5]); translate([0, 1.2, 1.5]) cube([1.3, 0.15, 1.5]); }
    }
    paint("iron") translate([PX[0] + PT / 2 + 0.1, TW + 0.2, FLOOR]) cube([2.4, 2.2, 3.6]);                      // safe
    paint("iron") translate([PIPE[0], PIPE[1], FLOOR]) { cylinder(r = 0.8, h = 2.4, $fn = 20);                       // office stove + pipe
        cylinder(r = 0.2, h = CEIL - FLOOR, $fn = 12); }
    // freight room: platform scale, crates, barrels
    paint("furniture") {
        translate([5, 10, FLOOR]) cube([6, 4.5, 0.12]);
        translate([4.4, 11.5, FLOOR]) { cube([0.4, 0.4, 4.6]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[1, 1, 2.5, 2, 2], [1, 3.5, 2, 2, 1.6], [3.6, 1, 2, 2.5, 2]]) translate([c[0], c[1], FLOOR]) cube([c[2], c[3], c[4]]);
        translate([1.2, 1.2, FLOOR + 2]) cube([2, 1.6, 1.4]);
        for (b = [[2.2, 20.5], [4.4, 20.8], [2.4, 18.4]]) translate([b[0], b[1], FLOOR]) cylinder(r = 1, h = 2.9, $fn = 20);
    }
}
module interior() { if (INTERIOR) { linings(); interior_fit(); } }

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
OUT = 2.4;                             // how far trim and braces stand off a wall
// long walls are cut between the end walls (the ends are full width); every panel outside face up
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -OUT, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "end_freight") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-OUT, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "end_waiting") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.3), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.5, W, 0, BAYX[1] - BAYX[0] + 1, BAYD + 1, PLATE); }
    if (PART == "interior") tiles(L - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(0.5)]) interior_fit();
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "dock") tiles(DK[0], DK[1]) translate([ft(DK[0]), ft(1), -ft(FLOOR - 0.35)]) dock();
    if (PART == "stovepipe") translate([0, 0, 0]) translate([-ft(PIPE[0]), -ft(PIPE[1]), -ft(roof_z(PIPE[1]) - 0.6)]) stovepipe();
    if (PART == "platform") tiles(TPL[1], TPL[2] + 1.7) translate([-ft(TPL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Sumner depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
