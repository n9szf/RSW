// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Chehalis_Depot.scad
//  MILWAUKEE ROAD (PUGET SOUND & WILLAPA HARBOR RY) - CHEHALIS, WASH. PASSENGER DEPOT
//  One-storey wood frame depot with a hip roof, built about 1914-16 when the PS&WH (Milwaukee
//  subsidiary) laid its Maytown - Raymond line through Chehalis. Stood on the east side of the
//  Milwaukee track just south of West Street, between the track and State Street (State Ave);
//  about 46.6659, -122.9733 (+- 30 ft, computed from the 1921 map). A separate frame freight
//  house stood north of West Street and a round wooden water tank south of the depot.
//  Still in use 4 Mar 1953; removal date not found. The site is a parking lot (2025).
//  Rib Side Works, 24 Dec 2026. Replaces the 19 Dec 2026 first-shape (60 x 24 ft gable) model.
//
//  SOURCES (all in ../Reference, see sources.txt)
//   - Postcard "Puget Sound & Willapa Harbor R R Depot, Chehalis, Wash", undated (1910s), Ainsworth
//     coll., Cascade Rail Foundation / PNR Archive WWAMP2331. Track side, north to the left.
//   - Milwaukee Road 1241 passing the depot and water tank, 4 Mar 1953, Stan F. Styles (Cascade Rail 2290).
//   - Northern Pacific station map, Chehalis, Aug 1920 / Jan 1921, 1 in = 100 ft (PNR Plat013160-61):
//     outline of "Pass. Depot". PS&WH valuation report (Michael Sol coll.).
//  KNOWN
//   - plan from the 1921 map (scaled, +- 3 ft; NOT written dimensions): enclosed body about 94 ft long,
//     main part 25 ft deep, the south 28 ft narrower (19 ft); open porch on posts at the NORTH end about
//     24 x 19 ft; track-side bay about 15 ft wide; street-side projection about 20 ft wide.
//   - hip roof with a break where the main part meets the narrower south part (and the porch); wide
//     eaves on exposed rafter ends and knee braces; one brick chimney; narrow clapboard over a band of
//     wider boards up to the window sills; "CHEHALIS" board on the south end of the roof.
//   - track side, north to south (postcard): porch posts, triple window, passenger door, bay, passenger
//     door, window, window, wide baggage door with transom. South end: one high band window.
//  ESTIMATE (to check)
//   - chimney on the baggage-part ridge just south of the roof break (postcard).
//   - the baggage part set in 2 ft on the track side and 4 ft on the street side, the porch 5 ft on the
//     track side and 2 ft on the street side (read off the 1921 outline; the postcard and the 1953 photo
//     show the steps in the track-side eave and the short diagonal hips above them).
//   - three-sided track bay (45 degree sides, a window in each), round columns on sill-high pedestals at
//     the porch (grouped at the corners) and beside the two track-side passenger doors, three steps up,
//     solid baggage doors under a small-paned transom, heavy rafter ends under a white eave edge (postcard).
//   - ERA 2 porch: closed in behind the columns with wainscot, clapboard and windows (1953 photo shows
//     the near corner only; the rest is a guess).
//   - every height: floor 1'-3" above the platform, wall plate 12 ft over the floor, roof pitch 7 in 12,
//     eave overhang 4'-6"; bay and projection depths (3'-6" and 3 ft, kept under the eave); opening places along the track side (read off the postcard in
//     perspective, +- 2 ft); every street-side and end opening; chimney place; the room layout;
//     ALL colours. ERA 1 = as built (light body, white trim, from the postcard tones);
//     ERA 2 = 1953 (Milwaukee standard grays; the porch looks glazed in by then, from the 1953 photo).
//
//  x along the track, x = 0 SOUTH (baggage) end, porch at the north end (x 94 - 118);
//  y = 0 street (town) side, track side +y (track-side wall at y = 25); feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_track_step", "wall_track_baggage", "wall_street", "wall_step", "wall_street_baggage",
//    "end_south", "end_north", "bay_track", "bay_street", "porch_frame", "porch_glazing" (ERA 2 only),
//    "roof_<n>" (n = 1..10, one flat panel per roof plane, see ROOFP; "roof_11" = hip and ridge caps),
//    "entrance_columns" (4 columns on pedestals for the two track-side passenger doors), "chimney", "signs", "brackets", "platform", "floor",
//    "interior" (floor, partitions and furniture; use it instead of "floor" when the interior is fitted).
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roof, chimney and signs off, 2 = also cut every wall at 7.5 ft above the floor.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 1;
INTERIOR = 1;
CUT     = 0;
COL_WAIN   = ERA == 2 ? "#8C8E89" : "#CFC8B4";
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


COL_BODY   = ERA == 2 ? "#BDBDB6" : "#DCD6C4";   // narrow clapboard above the wainscot
COL_TRIM   = ERA == 2 ? "#55585A" : "#EFEBDF";
COL_SASH   = ERA == 2 ? "#55585A" : "#3A3A36";
COL_ROOF   = "#55514B";
COL_DOOR   = ERA == 2 ? "#55585A" : "#6B5A44";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON]];

// ---- main sizes (feet) -----------------------------------------------------------------------
W = 25;  LB = 94;  SX = 28;  SY = 4;  SY2 = 23;   // body depth, body length, narrow south part: length, street and track walls
PX0 = 94;  PX1 = 118;  PY = 2;  PY2 = 20;      // porch x range, porch street and track edges (set in 2 and 5 ft)
TW = 0.5;                                     // wall thickness
FLOOR = 1.75;                                 // floor above grade (platform 0.5)
WAINT = FLOOR + 3.25;                         // top of the wide-board wainscot = window sills
PLATE = FLOOR + 12;
CEIL  = FLOOR + 11;
R = 7 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 4.5;                                     // eave overhang
ZE = PLATE + RT - R * OV;                     // top of the roof at the eave edge
GROOVE = max(0.05, 0.2 * SCALE / 304.8);
MUN = max(0.1, 0.3 * SCALE / 304.8);
CHIM = [25, 13.5];

module FT() scale(304.8 / SCALE) children();

// ---- outside walls: segments run anticlockwise (inside on the left) ----------------------------
// [start, end, start extension, end extension]  (negative = shortened by the wall thickness at a corner)
SEGS = [[[0, SY], [SX, SY], 0, TW],           // 0 street side of the narrow baggage part
        [[SX, SY], [SX, 0], 0, -TW],          // 1 street-side step where the main part starts
        [[SX, 0], [LB, 0], 0, 0],             // 2 street side of the main part
        [[LB, 0], [LB, W], -TW, -TW],         // 3 north end (behind the porch)
        [[LB, W], [SX, W], 0, 0],             // 4 track side of the main part
        [[SX, W], [SX, SY2], -TW, TW],        // 5 track-side step
        [[SX, SY2], [0, SY2], 0, 0],          // 6 track side of the baggage part
        [[0, SY2], [0, SY], -TW, -TW]];       // 7 south end
function slen(i) = norm(SEGS[i][1] - SEGS[i][0]);
function sang(i) = atan2(SEGS[i][1][1] - SEGS[i][0][1], SEGS[i][1][0] - SEGS[i][0][0]);
function ucoord(i, c) = let (p = SEGS[i][0], q = SEGS[i][1]) abs(q[0] - p[0]) > 0.01 ? abs(c - p[0]) : abs(c - p[1]);
module seg(i) FT() translate([SEGS[i][0][0], SEGS[i][0][1], 0]) rotate([0, 0, sang(i)]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();

// openings: [segment, centre (x or y), w, h, sill, type]
//  type 0 window 1-over-1, 1 triple window (w = one sash), 2 passenger door + transom, 3 double baggage door
//  + transom, 4 high band window (3 lights), 5 opening only (behind a bay)
SW = 3.0;  SH = 6.5;
OPENS = [
    // track side (postcard, north to south)
    [4, 84, 2.6, SH, WAINT, 1], [4, 72, 3.5, 7.5, FLOOR, 2], [4, 57, 12.6, 8.5, FLOOR, 5],
    [4, 44, 3.5, 7.5, FLOOR, 2], [4, 37, SW, SH, WAINT, 0], [6, 22, SW, SH, WAINT, 0], [6, 13, 6, 8, FLOOR, 3],
    // street side (ESTIMATE)
    [0, 13, 6, 8, FLOOR, 3], [0, 22, SW, SH, WAINT, 0],
    [2, 33, SW, SH, WAINT, 0], [2, 40, SW, SH, WAINT, 0], [2, 56.5, 17.6, 8.5, FLOOR, 5],
    [2, 71, SW, SH, WAINT, 0], [2, 77, 3.5, 7.5, FLOOR, 2], [2, 83, SW, SH, WAINT, 0], [2, 89, SW, SH, WAINT, 0],
    // ends (ESTIMATE except the south band window)
    [7, 13.5, 4.8, 2.2, FLOOR + 7.8, 4],
    [3, 5.5, SW, SH, WAINT, 0], [3, 11, 3.5, 7.5, FLOOR, 2], [3, 16.5, SW, SH, WAINT, 0]];
function ow(o) = o[5] == 1 ? 3 * o[2] + 1.0 : o[2];       // full opening width
function oh(o) = o[5] == 2 || o[5] == 3 ? o[3] + 1.5 : o[3];   // doors include the transom

// ---- wall slab in the wall frame: u along, v up, outside at w = 0, inside +w -------------------
module slab_raw(i) {
    u0 = -SEGS[i][2];  u1 = slen(i) + SEGS[i][3];
    difference() {
        translate([u0, 0.5, 0]) cube([u1 - u0, PLATE - 0.5, TW]);
        for (v = [WAINT + 0.33 : 0.33 : PLATE - 0.6]) translate([u0 - 1, v, -0.01]) cube([u1 - u0 + 2, 0.05, GROOVE]);   // clapboard
        for (v = [0.5 + 0.6 : 0.6 : WAINT - 0.4]) translate([u0 - 1, v, -0.01]) cube([u1 - u0 + 2, 0.06, GROOVE]);     // wide boards
        for (o = OPENS) if (o[0] == i) translate([ucoord(i, o[1]) - ow(o) / 2, o[4], -1]) cube([ow(o), oh(o), TW + 2]);
    }
}
module wall_body(i) {
    paint("wainscot") intersection() { slab_raw(i); translate([-50, 0, -1]) cube([300, WAINT, TW - 0.06 + 1]); }
    paint("walls")    intersection() { slab_raw(i); translate([-50, WAINT, -1]) cube([300, 40, TW - 0.06 + 1]); }
    paint(INTERIOR ? "lining" : "walls") intersection() { slab_raw(i); translate([-50, 0, TW - 0.06]) cube([300, 40, 1]); }
    len = slen(i);
    paint("trim") {
        translate([-SEGS[i][2] - 0.1, WAINT - 0.3, -0.2]) cube([len + SEGS[i][2] + SEGS[i][3] + 0.2, 0.3, 0.2]);   // wainscot cap
        translate([-SEGS[i][2] - 0.1, 0.5, -0.15]) cube([len + SEGS[i][2] + SEGS[i][3] + 0.2, 0.45, 0.15]);         // water table
        translate([-SEGS[i][2] - 0.1, PLATE - 0.8, -0.15]) cube([len + SEGS[i][2] + SEGS[i][3] + 0.2, 0.8, 0.15]);  // frieze
        for (u = [-0.15, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.55, PLATE - 0.5, 0.15]);                  // corner boards
    }
    for (o = OPENS) if (o[0] == i) translate([ucoord(i, o[1]), 0, 0]) opening_fill(o);
}
// window and door fittings, in the wall frame centred on u = 0
module sash1(w, h) {               // one 1-over-1 sash in its opening, glass at mid-wall
    paint("glass") translate([0, 0, TW / 2 - 0.03]) cube([w, h, 0.06]);
    paint("sash") {
        for (u = [0, w - 0.25]) translate([u, 0, TW / 2 - 0.1]) cube([0.25, h, 0.2]);
        for (v = [0, h / 2 - 0.1, h - 0.25]) translate([0, v, TW / 2 - 0.1]) cube([w, 0.25, 0.2]);
    }
}
module casing(w, h, sill) paint("trim") {
    for (u = [-w / 2 - 0.4, w / 2]) translate([u, sill, -0.2]) cube([0.4, h + 0.1, 0.2]);
    translate([-w / 2 - 0.5, sill + h, -0.28]) cube([w + 1.0, 0.5, 0.28]);                       // head
    if (sill > FLOOR + 0.1) translate([-w / 2 - 0.3, sill - 0.2, -0.35]) cube([w + 0.6, 0.2, 0.35 + TW / 2]);   // sill
}
module opening_fill(o) {
    w = o[2]; h = o[3]; s = o[4]; t = o[5];
    if (t == 0 || t == 4) {
        translate([-w / 2, s, 0]) if (t == 0) sash1(w, h); else {
            paint("glass") translate([0, 0, TW / 2 - 0.03]) cube([w, h, 0.06]);
            paint("sash") { for (k = [0 : 3]) translate([k * (w - 0.25) / 3, 0, TW / 2 - 0.1]) cube([0.25, h, 0.2]);
                            for (v = [0, h - 0.25]) translate([0, v, TW / 2 - 0.1]) cube([w, 0.25, 0.2]); }
        }
        casing(w, h, s);
    }
    if (t == 1) {
        for (k = [-1, 0, 1]) translate([k * (w + 0.5) - w / 2, s, 0]) sash1(w, h);
        paint("trim") for (k = [-0.5, 0.5]) translate([k * (w + 0.5) - 0.25, s, -0.2]) cube([0.5, h, 0.2 + TW / 2]);   // mullions
        casing(ow(o), h, s);
    }
    if (t == 2 || t == 3) {
        if (t == 3) paint("doors") difference() {                          // solid board doors
            translate([-w / 2, s, TW / 2 - 0.1]) cube([w, h, 0.2]);
            for (u = [-w / 2 + 0.5 : 0.5 : w / 2 - 0.2]) translate([u - 0.03, s - 1, TW / 2 - 0.2]) cube([0.06, h + 2, 0.15]);
        }
        if (t == 2) paint("doors") difference() {
            translate([-w / 2, s, TW / 2 - 0.1]) cube([w, h, 0.2]);
            for (k = (t == 2 ? [0] : [-1, 1])) translate([k * w / 4 - (t == 2 ? w / 2 - 0.4 : w / 4 - 0.4), s + h * 0.45, TW / 2 - 0.2])
                cube([(t == 2 ? w : w / 2) - 0.8, h * 0.45, 0.15]);                                  // glass panel recess
        }
        if (t == 2) paint("glass") for (k = (t == 2 ? [0] : [-1, 1])) translate([k * w / 4 - (t == 2 ? w / 2 - 0.4 : w / 4 - 0.4), s + h * 0.45, TW / 2 - 0.22])
            cube([(t == 2 ? w : w / 2) - 0.8, h * 0.45, 0.04]);
        if (t == 3) paint("trim") translate([-0.07, s, TW / 2 - 0.15]) cube([0.14, h, 0.15]);
        paint("glass") translate([-w / 2, s + h + 0.2, TW / 2 - 0.03]) cube([w, 1.1, 0.06]);              // transom
        paint("sash") { translate([-w / 2, s + h, TW / 2 - 0.1]) cube([w, 0.25, 0.2]);
                        if (t == 3) for (k = [1 : 4]) translate([-w / 2 + k * w / 5 - 0.06, s + h, TW / 2 - 0.1]) cube([0.12, 1.5, 0.2]); }
        casing(w, h + 1.5, s);
    }
}
// knee braces (post, strut, arm under the eave) and rafter tails, wall frame
module knee(u) {
    vt = PLATE - 0.05;  reach = OV - 0.5;
    hull() translate([u - 0.13, vt - 2.1, -0.3]) cube([0.26, 2.05, 0.3]);
    hull() { translate([u - 0.13, vt - 1.8, -0.45]) cube([0.26, 0.3, 0.2]);
             translate([u - 0.13, vt - R * reach - 0.45, -reach + 0.15]) cube([0.26, 0.3, 0.2]); }
    hull() { translate([u - 0.13, vt - 0.35, -0.3]) cube([0.26, 0.3, 0.3]);
             translate([u - 0.13, vt - R * reach - 0.35, -reach]) cube([0.26, 0.3, 0.3]); }
}
function knees(i) = let (len = slen(i), n = max(1, round((len - 2) / 7))) len < 8 ? [] : [for (k = [0 : n]) 1 + k * (len - 2) / n];
module wall_eave(i) paint("trim") {
    for (u = knees(i)) knee(u);
    for (u = [1 : 2 : slen(i) - 0.5]) hull() { translate([u - 0.15, PLATE - 0.7, -0.01]) cube([0.3, 0.7, 0.02]);
                                               translate([u - 0.15, PLATE - R * (OV - 0.3) - 0.6, -(OV - 0.3)]) cube([0.3, 0.6, 0.02]); }
}

// ---- bays: squared, under the eave. [x0, x1, depth, side 1 track / 0 street] -------------------
BAYS = [[50.5, 63.5, 3.5, 1], [46.5, 66.5, 3.0, 0]];
function bayh(b) = PLATE - R * b[2] - 0.2;
module bay_side(s) { if (s) children(); else translate([0, W, 0]) mirror([0, 1, 0]) children(); }
// track bay: three-sided (45 degree sides, a window in each), from the postcard and the 1921 outline
module bay_face(p, q, H, win) {
    L = norm(q - p); a = atan2(q[1] - p[1], q[0] - p[0]); e = 0.21;
    translate([p[0], p[1], 0]) rotate([0, 0, a]) rotate([90, 0, 0]) mirror([0, 0, 1]) {
        difference() {
            union() { paint("wainscot") translate([-e, 0.5, 0]) cube([L + 2 * e, WAINT - 0.5, TW]);
                      paint("walls") translate([-e, WAINT, 0]) cube([L + 2 * e, H - WAINT, TW]); }
            translate([L / 2 - win / 2, WAINT, -1]) cube([win, SH, TW + 2]);
            for (v = [WAINT + 0.33 : 0.33 : H - 0.6]) translate([-1, v, -0.01]) cube([L + 2, 0.05, GROOVE]);
        }
        translate([L / 2 - win / 2, WAINT, 0]) sash1(win, SH);
        translate([L / 2, 0, 0]) casing(win, SH, WAINT);
        paint("trim") { translate([-e, WAINT - 0.3, -0.2]) cube([L + 2 * e, 0.3, 0.2]); translate([-e, 0.5, -0.15]) cube([L + 2 * e, 0.45, 0.15]); }
    }
}
module bay_angled(b) FT() {
    x0 = b[0]; x1 = b[1]; d = b[2]; H = bayh(b);
    P = [[x1, W], [x1 - d, W + d], [x0 + d, W + d], [x0, W]];
    for (k = [0 : 2]) bay_face(P[k], P[k + 1], H, k == 1 ? 3.6 : 2.4);
    paint("floor") translate([0, 0, FLOOR - 0.15]) linear_extrude(0.15) offset(delta = -TW) polygon(P);
    paint("trim") { translate([0, 0, H - 0.9]) linear_extrude(0.9) difference() { offset(delta = 0.2) polygon(P); offset(delta = -TW) polygon(P); }
                    translate([0, 0, H - 0.25]) linear_extrude(0.25) offset(delta = 0.25) polygon(P); }
}
module bay_body(b) if (b[3] == 1) bay_angled(b); else bay_square(b);
module bay_square(b) FT() {
    x0 = b[0]; bw = b[1] - b[0]; d = b[2]; s = b[3];
    yb = s ? W : 0;  H = bayh(b);
    bay_side(s) {      // drawn for the track side, mirrored for the street
        difference() {
            union() {
                paint("wainscot") translate([x0, W - 0.01, 0.5]) cube([bw, d, WAINT - 0.5]);
                paint("walls") translate([x0, W - 0.01, WAINT]) cube([bw, d, H - WAINT]);
            }
            translate([x0 + TW, W - 0.5, FLOOR - 0.01]) cube([bw - 2 * TW, d - TW + 0.5, H]);          // hollow
            for (k = [-1, 0, 1]) translate([x0 + bw / 2 + k * bw / 3 - (bw / 3 - 1.2) / 2, W + d - 1, WAINT]) cube([bw / 3 - 1.2, 2, SH]);
            for (v = [WAINT + 0.33 : 0.33 : H - 0.6]) translate([x0 - 1, W + d - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
        }
        paint("floor") translate([x0 + TW, W - 0.5, FLOOR - 0.15]) cube([bw - 2 * TW, d - TW + 0.5, 0.15]);
        paint("trim") {
            translate([x0 - 0.15, W, WAINT - 0.3]) cube([bw + 0.3, d + 0.2, 0.3]);
            translate([x0 - 0.15, W, 0.5]) cube([bw + 0.3, d + 0.15, 0.45]);
            translate([x0 - 0.2, W, H - 0.8]) cube([bw + 0.4, d + 0.2, 1.0]);                    // frieze and cap
            for (u = [x0 - 0.15, x0 + bw - 0.25]) translate([u, W + d - 0.25, 0.5]) cube([0.4, 0.4, H - 0.5]);
        }
        for (k = [-1, 0, 1]) translate([x0 + bw / 2 + k * bw / 3, W + d, 0]) rotate([90, 0, 180]) translate([0, 0, -TW / 2])
            translate([-(bw / 3 - 1.2) / 2, WAINT, 0]) sash1(bw / 3 - 1.2, SH);
    }
}

// ---- roof: one flat panel per roof plane --------------------------------------------------------
// plane: O on the eave line at the roof top, psi turns local +y (downhill) into the world.
Y_T = W + OV;  Y_M = -OV;                           // main track and street eaves
Y_S = PY - OV;  YT_P = PY2 + OV;                    // porch street and track eaves
YS_S = SY - OV;  YT_S = SY2 + OV;                   // baggage part street and track eaves
RP = (PY + PY2) / 2;  HP = (PY2 - PY) / 2 + OV;     // porch ridge line and half span over the eaves
ROOFP = [  // [name, origin, psi, plan polygon]
    ["track",        [0, Y_T, ZE], 0,   [[SX - OV, Y_T], [LB + OV, Y_T], [81.5, 12.5], [40.5, 12.5]]],
    ["street_main",  [0, Y_M, ZE], 180, [[SX - OV, Y_M], [LB + OV, Y_M], [81.5, 12.5], [40.5, 12.5]]],
    ["hip_main_s",   [SX - OV, 0, ZE], 90,  [[SX - OV, Y_M], [SX - OV, YS_S], [37.5, 13.5], [SX - OV, YT_S], [SX - OV, Y_T], [40.5, 12.5]]],
    ["hip_main_n",   [LB + OV, 0, ZE], -90, [[LB + OV, Y_M], [LB + OV, Y_S], [LB + OV - (RP - Y_S), RP], [LB + OV, YT_P], [LB + OV, Y_T], [81.5, 12.5]]],
    ["street_south", [0, YS_S, ZE], 180, [[-OV, YS_S], [SX - OV, YS_S], [37.5, 13.5], [9.5, 13.5]]],
    ["hip_south",    [-OV, 0, ZE], 90,  [[-OV, YS_S], [-OV, YT_S], [9.5, 13.5]]],
    ["street_porch", [0, Y_S, ZE], 180, [[LB + OV, Y_S], [PX1 + OV, Y_S], [PX1 + OV - HP, RP], [LB + OV - (RP - Y_S), RP]]],
    ["hip_porch",    [PX1 + OV, 0, ZE], -90, [[PX1 + OV, Y_S], [PX1 + OV, YT_P], [PX1 + OV - HP, RP]]],
    ["track_south",  [0, YT_S, ZE], 0,   [[-OV, YT_S], [SX - OV, YT_S], [37.5, 13.5], [9.5, 13.5]]],
    ["track_porch",  [0, YT_P, ZE], 0,   [[LB + OV, YT_P], [PX1 + OV, YT_P], [PX1 + OV - HP, RP], [LB + OV - (RP - Y_S), RP]]]];
// 10 panels; "roof_11" = hip and ridge caps
module pplace(P) translate(P[1]) rotate([0, 0, P[2]]) rotate([-A, 0, 0]) children();
module punplace(P) rotate([A, 0, 0]) rotate([0, 0, -P[2]]) translate(-P[1]) children();
module panel_local(P) difference() {     // panel in its own plane frame: top at z = 0, downhill +y
    punplace(P) intersection() {
        translate([0, 0, ZE - 2]) linear_extrude(30) polygon(P[3]);
        pplace(P) translate([-300, -300, -T]) cube([600, 600, T]);
    }
    for (d = [0.42 : 0.42 : 30]) translate([-300, -d, -0.05]) cube([600, 0.06, 1]);           // shingle courses
}
module roof_all() {
    FT() paint("roof") for (P = ROOFP) pplace(P) panel_local(P);
    FT() paint("trim") for (P = ROOFP) pplace(P) intersection() {                       // eave fascia (white in the postcard)
        punplace(P) translate([0, 0, ZE - 2]) linear_extrude(30) polygon(P[3]);
        translate([-300, -0.25, -T - 0.35]) cube([600, 0.27, T + 0.33]);
    }
    FT() paint("roof") caps();
}
// hip and ridge caps: thin boards along every hip and ridge (from the plan polygons)
HIPS = [[[-OV, YS_S], [9.5, 13.5]], [[-OV, YT_S], [9.5, 13.5]], [[9.5, 13.5], [37.5, 13.5]],
        [[SX - OV, Y_M], [40.5, 12.5]], [[SX - OV, Y_T], [40.5, 12.5]], [[40.5, 12.5], [81.5, 12.5]], [[LB + OV, Y_M], [81.5, 12.5]],
        [[LB + OV, Y_T], [81.5, 12.5]], [[LB + OV - (RP - Y_S), RP], [PX1 + OV - HP, RP]],
        [[PX1 + OV, Y_S], [PX1 + OV - HP, RP]], [[PX1 + OV, YT_P], [PX1 + OV - HP, RP]]];
function topz(p) = max(rzb(p, 0), rzb(p, 1), rzb(p, 2));
// roof height over a plan point: highest of the three hipped blocks (south part, main, porch)
BLK = [[-OV, 40 + OV, YS_S, YT_S], [SX - OV, LB + OV, Y_M, Y_T], [70, PX1 + OV, Y_S, YT_P]];
function rzb(p, b) = let (k = BLK[b], x = p[0], y = p[1]) (x < k[0] - 0.01 || x > k[1] + 0.01 || y < k[2] - 0.01 || y > k[3] + 0.01) ? -99 :
    ZE + R * min(x - k[0], k[1] - x, y - k[2], k[3] - y);
module caps() for (h = HIPS) {
    a = h[0]; b = h[1];
    za = topz(a) - 0.05;  zb = topz(b) - 0.05;
    hull() { translate([a[0], a[1], za]) cube([0.5, 0.5, 0.25], center = true); translate([b[0], b[1], zb]) cube([0.5, 0.5, 0.25], center = true); }
}

// ---- chimney: brick stack on the main ridge (ESTIMATE place) -------------------------------------
CHTOP = ZE + R * ((SY2 - SY) / 2 + OV) + 4.5;
module chimney() FT() paint("chimney") difference() {
    union() { translate([CHIM[0] - 0.75, CHIM[1] - 0.9, PLATE]) cube([1.5, 1.8, CHTOP - PLATE]);
              translate([CHIM[0] - 0.95, CHIM[1] - 1.1, CHTOP - 0.4]) cube([1.9, 2.2, 0.4]); }
    intersection() { pplace(ROOFP[8]) translate([-300, -300, -50]) cube([600, 600, 50 - 0.02]);
                     pplace(ROOFP[4]) translate([-300, -300, -50]) cube([600, 600, 50 - 0.02]); }
}

// ---- name boards on the roof at each end (south from the postcard, north ESTIMATE) -----------------
module sign_board(x, s, y) FT() translate([x, y, ZE + R * 1.6]) rotate([0, 0, s ? -90 : 90]) {
    paint("sign") translate([-3.6, -0.1, 0]) cube([7.2, 0.2, 1.3]);
    paint("trim") for (u = [-2.6, 2.6]) translate([u - 0.1, 0.1, -1]) cube([0.2, 0.2, 1.2]);
    paint("letters") translate([0, -0.1, 0.65]) rotate([90, 0, 0])
        linear_extrude(0.1) text("CHEHALIS", size = 0.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module signs() { sign_board(-OV + 1.6, 1, (SY + SY2) / 2); sign_board(PX1 + OV - 1.6, 0, RP); }

// ---- porch on posts at the north end ------------------------------------------------------------
// columns on solid pedestals up to the sills, grouped at the outer corners (postcard; places ESTIMATE)
PCOL = [[95.6, PY2 - 0.6], [106, PY2 - 0.6], [115.4, PY2 - 0.6], [PX1 - 0.6, PY2 - 0.6], [PX1 - 0.6, PY2 - 2.6],
        [95.6, PY + 0.6], [106, PY + 0.6], [115.4, PY + 0.6], [PX1 - 0.6, PY + 0.6], [PX1 - 0.6, PY + 2.6], [PX1 - 0.6, RP]];
module column(x, y, top, base = FLOOR) {     // pedestal from the deck (or platform) to the sill, round column, capital
    translate([x - 0.75, y - 0.75, base]) cube([1.5, 1.5, WAINT - base]);
    translate([x - 0.9, y - 0.9, WAINT - 0.25]) cube([1.8, 1.8, 0.25]);
    translate([x, y, WAINT]) cylinder(r1 = 0.42, r2 = 0.36, h = top - WAINT - 0.35, $fn = 24);
    translate([x - 0.6, y - 0.6, top - 0.35]) cube([1.2, 1.2, 0.35]);
}
module porch_frame() FT() {
    paint("trim") {
        for (p = PCOL) column(p[0], p[1], PLATE - 1.1);
        translate([PX0, PY2 - 1.0, PLATE - 1.1]) cube([PX1 - PX0, 0.8, 1.1]);              // beams
        translate([PX0, PY + 0.2, PLATE - 1.1]) cube([PX1 - PX0, 0.8, 1.1]);
        translate([PX1 - 1.0, PY + 0.2, PLATE - 1.1]) cube([0.8, PY2 - PY - 0.4, 1.1]);
    }
    paint(INTERIOR ? "lining" : "trim") translate([PX0, PY, PLATE - 0.12]) cube([PX1 - PX0, PY2 - PY, 0.12]);   // beadboard ceiling
}
// ERA 2: porch closed in behind the columns (1953 photo, the far sides ESTIMATE): wainscot, clapboard, windows
module porch_glazing() FT() if (ERA == 2) {
    runs = [[[PX0 + TW, PY2 - 0.6], [PX1 - 0.6, PY2 - 0.6], [100.8, 110.7]], [[PX0 + TW, PY + 0.6], [PX1 - 0.6, PY + 0.6], [100.8, 110.7]],
            [[PX1 - 0.6, PY + 0.6], [PX1 - 0.6, PY2 - 0.6], [6.8, 15.2]]];
    for (r = runs) let (a = r[0], b = r[1], L = norm(b - a), ang = atan2(b[1] - a[1], b[0] - a[0]),
                        wu = [for (c = r[2]) abs(ang) < 1 ? c - a[0] : c - a[1]])
        translate([a[0], a[1], 0]) rotate([0, 0, ang]) rotate([90, 0, 0]) translate([0, 0, -TW / 2]) {
            difference() {
                union() { paint("wainscot") translate([0, FLOOR, 0]) cube([L, WAINT - FLOOR, TW]);
                          paint("walls") translate([0, WAINT, 0]) cube([L, PLATE - 1.1 - WAINT, TW]); }
                for (u = wu) translate([u - SW / 2, WAINT, -1]) cube([SW, SH - 1, TW + 2]);
                for (v = [WAINT + 0.33 : 0.33 : PLATE - 1.2]) for (z = [-0.01, TW - GROOVE + 0.01]) translate([-1, v, z]) cube([L + 2, 0.05, GROOVE]);
            }
            for (u = wu) { translate([u - SW / 2, WAINT, 0]) sash1(SW, SH - 1); translate([u, 0, 0]) casing(SW, SH - 1, WAINT); }
            paint("trim") translate([0, WAINT - 0.3, -0.2]) cube([L, 0.3, TW + 0.4]);
        }
}
// track-side passenger entrances: columns on pedestals each side, three steps up (postcard, 1953 photo)
ENTR = [44, 72];
module entrance_columns() FT() paint("trim") for (x = ENTR, s = [-1, 1]) column(x + s * 2.85, W + 0.9, PLATE - R * 0.9 - 0.05, TPL[3]);
// ---- platform, porch floor and steps (ESTIMATE) ----------------------------------------------------
TPL = [-10, PX1 + 20, 14, 0.5];
module platform() FT() paint("platform") difference() {
    union() {
        translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
        translate([TPL[0], SY2, 0]) cube([SX - TPL[0], W - SY2 + 0.01, TPL[3]]);                  // in front of the baggage part
        translate([PX0, PY, 0]) cube([PX1 - PX0, W - PY, FLOOR]);                                   // porch deck
        translate([13 - 3.5, SY2, 0]) cube([7, 1.4, (FLOOR + TPL[3]) / 2]);                         // baggage door step
        for (x = ENTR, k = [1 : 3]) translate([x - 2.1, W, 0]) cube([4.2, 4 - k, TPL[3] + k * (FLOOR - TPL[3]) / 3]);   // 3 steps up
        translate([PX0, PY2, 0]) cube([TPL[0] + TPL[1] - PX0, W - PY2 + 0.01, TPL[3]]);           // beside the porch
        translate([PX1, RP - 5, 0]) cube([1.5, 10, FLOOR / 2]);                                    // porch end step
    }
    for (y = [W + 0.5 : 0.5 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
    for (x = [PX0 + 0.5 : 0.5 : PX1]) translate([x, PY - 1, FLOOR - 0.04]) cube([0.04, W, 1]);
}
// street-side door steps
module street_steps() FT() paint("platform") for (x = [13, 77]) translate([x - 2.5, x < 20 ? SY - 1.4 : -1.4, 0]) cube([5, 1.4, FLOOR / 2]);

// ---- the shell -----------------------------------------------------------------------------------
module body() {
    for (i = [0 : len(SEGS) - 1]) seg(i) wall_body(i);
    for (b = BAYS) bay_body(b);
    paint("foundation") FT() { translate([0, SY, 0]) cube([SX + 0.1, SY2 - SY, 0.5]); translate([SX, 0, 0]) cube([LB - SX, W, 0.5]); }
    porch_frame();
    porch_glazing();
    entrance_columns();
}
module eaves() for (i = [0 : len(SEGS) - 1]) seg(i) wall_eave(i);
module assembled() {
    if (CUT == 2) intersection() { union() { body(); interior(); } FT() translate([-30, -30, -1]) cube([PX1 + 60, W + 60, FLOOR + 8.5]); }
    else { body(); eaves(); interior(); }
    if (CUT == 0) { roof_all(); chimney(); signs(); }
    platform();
    street_steps();
}

// ---- interior (ESTIMATE layout) --------------------------------------------------------------------
// baggage room 0-28 | general waiting room 28-47 | agent's office 47-66 (track bay, street projection)
// | ladies' waiting room 66-94 | porch. Plaster-and-beadboard walls, 11 ft ceiling, wood floor.
PARTS = [[SX, 18, 0, SY, SY2], [47, 8, 18, 0, W], [66, 8, 18, 0, W]];    // [x, door y, ticket window y (0 none), y start, y end]
PT = 0.4;
module partition(x, doory, tw, y0, y1) {
    paint("lining") difference() {
        translate([x - PT / 2, y0 + TW, FLOOR]) cube([PT, y1 - y0 - 2 * TW, CEIL - FLOOR]);
        translate([x - 1, doory - 1.5, FLOOR - 0.1]) cube([2, 3, 7.1]);
        if (tw) translate([x - 1, tw - 1.2, FLOOR + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        for (s = [-1, 1]) translate([x + s * (PT / 2 + 0.05) - 0.05, doory - 1.8, FLOOR]) cube([0.1, 0.3, 7.3]);
        translate([x - PT / 2 - 0.1, doory - 1.8, FLOOR + 7]) cube([PT + 0.2, 3.6, 0.3]);
        translate([x - PT / 2 - 0.1, y0 + TW, FLOOR]) cube([PT + 0.2, y1 - y0 - 2 * TW, 0.5]);
        if (tw) { translate([x - 1.2, tw - 1.5, FLOOR + 3.4]) cube([2.4, 3, 0.2]);
                  for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, tw + k - 0.04, FLOOR + 3.6]) cube([0.1, 0.08, 2.4]); }
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();
module wall_bench(x0, y0, len, dir) {   // dir: 0 back toward -y, 1 back toward +y, 2 back toward +x, 3 back toward -x
    paint("furniture") rotate_about(x0, y0, dir == 2 ? 90 : dir == 1 ? 180 : dir == 3 ? -90 : 0) {
        translate([x0, y0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
        translate([x0, y0, FLOOR + 1.55]) cube([len, 0.15, 1.6]);
        for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, FLOOR]) cube([0.2, 1.6, 1.4]);
    }
}
module stove(x, y) paint("iron") {
    translate([x, y, FLOOR]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        cylinder(r = 0.22, h = CEIL - FLOOR, $fn = 12); }
    translate([x - 1.6, y - 1.6, FLOOR]) cube([3.2, 3.2, 0.06]);
}
module floor_shape(h) { translate([TW + 0.01, SY + TW + 0.01, 0]) cube([SX - 0.02, SY2 - SY - 2 * TW - 0.02, h]);
                        translate([SX + TW, TW + 0.01, 0]) cube([LB - SX - 2 * TW - 0.01, W - 2 * TW - 0.02, h]); }
module interior_fit() FT() {
    paint("floor") difference() {
        translate([0, 0, 0.5]) floor_shape(FLOOR - 0.5);
        for (u = [TW + 0.5 : 0.5 : LB - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        translate([1.2, SY + 1.2, 0]) cube([SX - 1.4, SY2 - SY - 2.4, FLOOR - 0.4]);          // hollow underneath
        translate([SX + 1.2, 1.2, 0]) cube([LB - SX - 2.4, W - 2.4, FLOOR - 0.4]);
    }
    for (p = PARTS) partition(p[0], p[1], p[2], p[3], p[4]);
    // general waiting room (28-47): wall benches, stove under the chimney
    wall_bench(29, TW + 0.05, 8, 0);  wall_bench(40, W - TW - 0.05, 4, 1);
    wall_bench(SX + PT / 2 + 0.05, 13, 9, 3);
    stove(CHIM[0], CHIM[1]);                     // baggage room, under the chimney
    stove(38, 14);
    // ladies' waiting room (66-94)
    wall_bench(LB - TW - 0.05, 2, 7, 2);  wall_bench(LB - TW - 0.05, 19, 4, 2);
    wall_bench(91, W - TW - 0.05, 12, 1);  wall_bench(70, TW + 0.05, 3, 0);
    paint("furniture") translate([75, 12.2, FLOOR]) { cube([10, 0.2, 3.1]); translate([0, -1.6, 1.4]) cube([10, 3.4, 0.15]);
        for (u = [0, 4.9, 9.8]) translate([u, -1.6, 0]) cube([0.2, 3.4, 1.4]); }
    stove(80, 20);
    // agent's office (47-66): telegraph table in the bay, desk in the street projection, safe, ticket cases
    paint("furniture") {
        translate([51, W - TW - 2.5, FLOOR + 2.5]) cube([12, 2.4, 0.15]);
        for (u = [51.1, 62.7]) translate([u, W - TW - 2.4, FLOOR]) cube([0.2, 2.2, 2.5]);
        translate([52, TW + 0.1, FLOOR]) { cube([9, 2.6, 2.5]); translate([0, 0, 2.5]) cube([9, 2.6, 0.12]); }
        translate([55.5, 3.6, FLOOR]) { cube([1.4, 1.4, 1.5]); translate([0, 1.3, 1.5]) cube([1.4, 0.15, 1.5]); }
        translate([56, W - TW - 3.6, FLOOR]) { cube([1.3, 1.3, 1.5]); translate([0, 1.2, 1.5]) cube([1.3, 0.15, 1.5]); }
        for (x = [47 + PT / 2, 66 - PT / 2 - 2.2]) translate([x, 16, FLOOR]) { cube([2.2, 4, 3.4]); translate([x < 50 ? 0 : 0.6, 0.2, 3.4]) cube([1.6, 3.6, 2.6]); }
    }
    paint("iron") translate([62.5, TW + 0.2, FLOOR]) cube([2.4, 2.2, 3.6]);
    // baggage room: platform scale, trucks, trunks, crates
    paint("furniture") {
        translate([6, 13, FLOOR]) cube([6, 4.5, 0.12]);
        translate([5.4, 14.5, FLOOR]) { cube([0.4, 0.4, 4.6]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[1, SY + 1, 2.5, 2, 2], [1, SY + 3.5, 2, 2, 1.6], [3.6, SY + 1, 2, 2.5, 2], [20, SY + 1, 3, 2, 2.2], [23.5, SY + 1, 2.5, 2, 1.5]])
            translate([c[0], c[1], FLOOR]) cube([c[2], c[3], c[4]]);
        translate([11, 18.5, FLOOR + 1]) cube([9, 3, 0.15]);                                         // baggage truck
        for (u = [11.5, 19]) translate([u, 18.5, FLOOR]) cube([0.4, 3, 1]);
    }
    // porch benches
    wall_bench(PX0 + TW + 0.05, PY + 6.5, 5, 3);
}
module interior() { if (INTERIOR) interior_fit(); }

// ---- kit: lay parts flat and cut them to the print bed ---------------------------------------------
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
WALLKIT = [["wall_street_baggage", 0], ["wall_step", 1], ["wall_street", 2], ["end_north", 3], ["wall_track", 4],
           ["wall_track_step", 5], ["wall_track_baggage", 6], ["end_south", 7]];
module wall_flat(i) translate([ft(SEGS[i][2] + 0.6), 0, ft(TW)]) mirror([0, 0, 1]) scale(304.8 / SCALE) wall_body(i);   // outside face up
module kit() {
    for (k = WALLKIT) if (PART == k[0]) let (i = k[1]) tiles(slen(i) + SEGS[i][2] + SEGS[i][3] + 1.2, PLATE + 0.2) wall_flat(i);
    if (PART == "bay_track" || PART == "bay_street") let (b = BAYS[PART == "bay_track" ? 0 : 1])
        intersection() { bay_kit(b); translate([-1, -1, 0]) cube([2000, 2000, 2000]); }
    if (PART == "entrance_columns") FT() for (k = [0 : 3]) translate([1 + k * 2.2, 1, -TPL[3]]) column(0, 0, PLATE - R * 0.9 - 0.05, TPL[3]);
    if (PART == "porch_frame") tiles(PX1 - PX0, PY2 - PY + 1) translate([-ft(PX0), -ft(PY - 0.5), ft(PLATE)]) mirror([0, 0, 1]) porch_frame();
    if (PART == "porch_glazing") tiles(PX1 - PX0, PY2 - PY + 1) translate([-ft(PX0), -ft(PY - 0.5), -ft(FLOOR)]) porch_glazing();
    for (n = [0 : len(ROOFP) - 1]) if (PART == str("roof_", n + 1)) let (P = ROOFP[n])
        echo(str("roof_", n + 1, " = ", P[0])) roof_flat(P);
    if (PART == "roof_11") FT() caps_flat();
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "signs") FT() for (k = [0, 1]) translate([0.5, k * 3 + 1.5, 0]) sign_flat();
    if (PART == "brackets") FT() for (k = [0 : 47]) translate([(k % 12) * 4.6 + 4.5, floor(k / 12) * 2.8 - PLATE + 2.3, 0.13]) rotate([0, 90, 0]) knee(0);
    if (PART == "platform") tiles(TPL[1], TPL[2] + W - PY + 1) translate([-ft(TPL[0]), -ft(PY - 0.5), 0]) platform();
    if (PART == "interior") tiles(LB - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(0.5)]) interior_fit();
    if (PART == "floor") tiles(LB - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), 0]) FT() paint("foundation") floor_shape(0.4);
}
// bay laid face up: drawn in world, turned so its outside face is up
module bay_kit(b) {
    if (b[3] == 1) translate([-ft(b[0] - 0.5), ft(PLATE), -ft(W)]) rotate([90, 0, 0]) bay_body(b);
    else translate([-ft(b[0] - 0.5), 0, 0]) rotate([-90, 0, 0]) bay_body(b);
}
module roof_flat(P) {
    bb = [min([for (p = P[3]) p[0]]), max([for (p = P[3]) p[0]]), min([for (p = P[3]) p[1]]), max([for (p = P[3]) p[1]])];
    span = (P[2] == 0 || P[2] == 180) ? bb[1] - bb[0] : bb[3] - bb[2];
    deep = ((P[2] == 0 || P[2] == 180) ? bb[3] - bb[2] : bb[1] - bb[0]) / cos(A);
    tiles(span + 1, deep + 1) translate([ft(0.5 - (P[2] == 0 ? bb[0] : P[2] == 180 ? -bb[1] : P[2] == 90 ? bb[2] : -bb[3])), ft(deep + 0.5), ft(T)])
        FT() panel_local(P);
}
module caps_flat() for (k = [0 : len(HIPS) - 1]) let (h = HIPS[k], a = h[0], b = h[1], L = norm([b[0] - a[0], b[1] - a[1], topz(b) - topz(a)]))
    translate([0, k * 1.0, 0]) cube([L, 0.5, 0.25]);
module sign_flat() { translate([0, 0, 0]) { paint("sign") translate([0, 0, 0]) cube([7.2, 1.3, 0.2]);
    paint("letters") translate([3.6, 0.65, 0.2]) linear_extrude(0.1) text("CHEHALIS", size = 0.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    paint("trim") for (u = [1.0, 6.2]) translate([u - 0.1, -1, 0]) cube([0.2, 1.2, 0.2]); } }

if (PART == "all") assembled(); else kit();
echo(str("Chehalis depot at 1:", SCALE, ": body ", round(ft(LB)), " x ", round(ft(W)), " mm, with porch ", round(ft(PX1)),
         " mm, ridge ", round(ft(ZE + R * (W / 2 + OV))), " mm high"));
