// =====================================================================
//  MILWAUKEE ROAD (C.M.&P.S.) - SECTION FOREMAN'S HOUSE, STANDARD 24 x 26 FT DWELLING, 1909
//  TYPICAL, labelled as such: one kit for the company house that stood beside the section
//  tool house at the small stations of the Puget Sound line (Coast Division, Washington).
//
//  SOURCE (exact, read off the blueprint): Chicago, Milwaukee & Puget Sound Ry. "24' x 26'
//    Agent's Dwelling", Seattle 1909, J.J. Harding; "This plan to be used at Kittitas, Beverly".
//    ICC structure 16-109. Milwaukee Public Library, Milwaukee Road Archives, MRAC 20, item
//    WA272 (content.mpl.org MilwRoad id 8615). Viewed through Shops 8 Dec 2026.
//  WHY A DWELLING PLAN: no Milwaukee Road section-house drawing for Washington is online. The
//    railroad's own standard section houses (two-room and four-room 1912, four-room 1925,
//    Montana two-storey 1909) are listed in the Lentzner collection, U. of Montana (Archives
//    West xv335219), not digitised. This 1909 Puget Sound standard four-room cottage (kitchen,
//    dining room, living room, bedroom + pantry, closet) is the company house the line built
//    for its small-station staff in Washington, so it is used as the typical section house.
//    TO CHECK against the 1912 standard four-room section house plan when one can be had.
//
//  KNOWN (blueprint): 24 ft front x 26 ft deep, front gable; 1/4 pitch (6 in 12) shingle roof,
//    2x4 rafters at 16 in, 2 ft eaves; 6 in bevel siding on 7/8 shiplap; 9 ft 0 in clear ceiling;
//    floor on 10 in pile heads, five in each row, skirt of "1st ceiling" (beaded boards) below the
//    floor; windows two lights over two, lights 16 x 24 in, sill 2 ft 6 in above the floor;
//    doors 2 ft 8 in x 6 ft 8 in, five panels (No. 8284); brick chimney with an 8 x 8 flue
//    beside the kitchen/bedroom wall; king-post truss in the front gable (3x6 S4S);
//    front porch (stoop) 8 x 4 ft at the right corner, rear porch 8 x 4 ft by the kitchen door,
//    3 ft 6 in steps. Front: windows 5 ft 6 in and 14 ft 6 in from the left, door 4 ft from the right.
//    Sides from the back: left (kitchen/dining) 5 ft 6 in and 18 ft 6 in; right (bedroom/living)
//    9 ft 6 in and 20 ft.
//  ESTIMATE: floor height above grade (2 ft), plate height (FLOOR + 9.6 ft), the rear wall
//    openings (kitchen door, small pantry and closet sash), rear gable ornament (drawn like the
//    front), chimney height, colours (RSW Milwaukee Road gray, not confirmed for dwellings).
//
//  x = across the front, y = 0 back (town side), +y front, facing the track. Feet. Seen from the
//  track the door is on the RIGHT, at small x: model x = 24 - (x on the blueprint plan, from its left).  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all", "body" (walls, skirt, openings), "roof" (roof, gable trusses, chimney top),
//        "porches" (both stoops with steps).
//  QX, QY: -1 = whole part; 0/1 = left/right (QX) or back/front (QY) half, cut at x = 12,
//        y = 13 (for the G scale print bed). Rib Side Works, 8 Dec 2026. FIRST SHAPE.
// =====================================================================
SCALE = 87;   // HO scale 1-87 - stand-alone kit file (builder inlined, no includes)
PART  = "all";
QX = -1;  QY = -1;
// ---- shared builder rsw_depot.scad, inlined 8 Dec 2026 ----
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

// FLOOR = 1.5; (set below)   // floor above grade (ft) unless a station sets it
// WAIN  = 4; (set below)     // wainscot / belt height above the floor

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

W = 24;  D = 26;                // front width (x) and depth (y)
FLOOR = 2.0;                    // ESTIMATE: floor above grade on pile heads
WAIN  = 0.6 - FLOOR;            // no belt course: the builder's belt drops onto the water table
PLATE = FLOOR + 9.6;            // 9 ft clear + ceiling joists
RISE  = 0.5;                    // 1/4 pitch = 6 in 12
OV    = 1.9;                    // 2 ft eaves (kept under 2 so the builder adds no brackets)
SW = 2.8;  SH = 4.6;  SILL = FLOOR + 2.5;   // 2/2 sash, 16 x 24 in lights
RIDGE = PLATE + RISE * W / 2;
B = [0, W, 0, D];
CX = 14;  CY = 11.3;           // chimney (8 x 8 flue, 1'-6" brick stack)

// ---- details -----------------------------------------------------------------
module win22(w = SW, h = SH, sill = SILL) {           // builder sash + centre muntin = 2/2
    window(w, h, sill);
    paint("sash") translate([-ft(0.06), ft(sill), 0]) cube([ft(0.12), ft(h), ft(0.18)]);
}
module door5(w = 2.67, h = 6.67) translate([-ft(w) / 2, ft(FLOOR), 0]) {      // five-panel door
    paint("doors") {
        cube([ft(w), ft(h), ft(0.15)]);
        for (k = [0 : 4]) translate([ft(0.4), ft(0.4 + k * (h - 0.8) / 5 + 0.08), ft(0.15)])
            cube([ft(w - 0.8), ft((h - 0.8) / 5 - 0.16), ft(0.05)]);
    }
    paint("trim") {
        for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h + 0.4), ft(0.25)]);
        translate([-ft(0.5), ft(h), 0]) cube([ft(w + 1), ft(0.45), ft(0.3)]);
    }
}
// king-post truss in a gable, drawn in the (u, z) plane, u = 0..W, z from the plate
module truss_2d() {
    zc = 3.2;  t = 0.25;                                    // collar tie height above the plate
    uc = W / 2 - (RISE * W / 2 - zc) / RISE;                // where the collar meets the rake
    function P(u, z) = [ft(u), ft(z)];
    polygon([P(uc, zc), P(W - uc, zc), P(W - uc, zc + t), P(uc, zc + t)]);                 // collar
    polygon([P(W / 2 - t, zc - 0.6), P(W / 2 + t, zc - 0.6), P(W / 2 + t, RISE * W / 2), P(W / 2 - t, RISE * W / 2)]);   // king post with drop
    for (s = [-1, 1]) let (u0 = W / 2, u1 = W / 2 + s * 2.6)
        hull() { translate(P(u0, zc + t)) square(ft(0.25), center = true); translate(P(u1, RISE * abs(u1 - u0) + zc + 1.4 - RISE * 1.2)) square(ft(0.25), center = true); }
    for (s = [-1, 1]) let (u0 = W / 2, u1 = W / 2 + s * 4.6)                                  // struts to the rakes
        hull() { translate(P(u0, zc + t)) square(ft(0.25), center = true); translate(P(u1, RISE * (W / 2 - abs(u1 - u0)) - 0.2)) square(ft(0.25), center = true); }
}

// ---- the parts ---------------------------------------------------------------
module body() {
    // walls via the builder: kind 5 = no roof (the roof is its own print part)
    block([0, W, 0, D, PLATE, RISE, 5, OV, 0]);
    gable_ends(0, W, 0, D, PLATE, RISE, 2, 0);
    // skirt of beaded "ceiling" boards from grade to the floor, flush with the siding
    paint("walls") difference() {
        fbox(-0.05, -0.05, 0, W + 0.1, D + 0.1, FLOOR);
        for (x = [0.5 : 0.5 : W - 0.2]) for (y = [-0.08, D + 0.03]) fbox(x - 0.03, y, 0, 0.06, 0.05, FLOOR - 0.1);
    }
    paint("trim") fbox(-0.15, -0.15, FLOOR - 0.15, W + 0.3, D + 0.3, 0.3);   // water table at the floor
    // front (side 1, track side). on_face side 1 is drawn mirrored, so x is measured from x = 0 as usual
    for (x = [W - 5.5, W - 14.5]) on_face(B, x, 1) win22();
    on_face(B, 4, 1) door5();
    // back (side 0, town side): kitchen door, pantry and closet sash (ESTIMATE places)
    on_face(B, W - 6, 0) door5();
    on_face(B, W - 14.5, 0) window(1.3, 2.6, FLOOR + 4.2);     // "1-lt 15 x 30" pantry sash
    on_face(B, W - 21, 0) window(1.3, 2.6, FLOOR + 4.2);       // closet
    // x = 24 end (side 3, plan left): kitchen 5'6", dining 18'6" from the back;
    // x = 0 end (side 2, plan right): bedroom 9'6", living room 20' from the back
    for (y = [5.5, 18.5]) on_face(B, y, 3) win22();
    for (y = [9.5, 20])   on_face(B, y, 2) win22();
}
module roofpart() {
    roof(0, W, 0, D, PLATE, RISE, 2, OV);
    // open rake: barge boards on both gables
    paint("trim") for (y = [-1.05, D + 0.8]) translate([0, ft(y + 0.25), ft(PLATE)]) rotate([90, 0, 0])
        linear_extrude(ft(0.25)) difference() {
            polygon([[-ft(OV), -ft(RISE * OV)], [ft(W / 2), ft(RISE * W / 2)], [ft(W + OV), -ft(RISE * OV)]]);
            polygon([[-ft(OV) + 1, -ft(RISE * OV) - 1], [ft(W / 2), ft(RISE * W / 2 - 0.8)], [ft(W + OV) - 1, -ft(RISE * OV) - 1]]);
        }
    // king-post trusses in the gables, just proud of the gable walls
    paint("trim") for (y = [-0.12, D + 0.12]) translate([0, ft(y) + (y < 0 ? 0 : ft(0.25)), ft(PLATE)]) rotate([90, 0, 0])
        linear_extrude(ft(0.25)) truss_2d();
    // chimney top: from the ceiling up through the roof, corbelled cap
    paint("chimney") {
        fbox(CX - 0.75, CY - 0.75, PLATE, 1.5, 1.5, RIDGE + 2.2 - PLATE);
        fbox(CX - 0.95, CY - 0.95, RIDGE + 1.8, 1.9, 1.9, 0.35);
    }
}
module stoop(x0, y0, dir) {                     // 8 x 4 ft porch deck with 3'6" steps; dir +1 front, -1 back
    yd = dir > 0 ? y0 : y0 - 4;
    paint("platform") {
        fbox(x0, yd, FLOOR - 0.35, 8, 4, 0.35);
        for (i = [0 : 1]) fbox(x0 + 2.25, dir > 0 ? y0 + 4 + i : y0 - 5 - i, 0, 3.5, 1, FLOOR - 0.35 - (i + 1) * (FLOOR / 3));
    }
    paint("foundation") for (x = [x0 + 0.2, x0 + 7.2]) fbox(x, dir > 0 ? y0 + 3 : y0 - 3.8, 0, 0.6, 0.6, FLOOR - 0.35);
}
module porches() { stoop(0, D, 1); stoop(W - 10, 0, -1); }

module cut() {
    if (QX < 0 && QY < 0) children();
    else intersection() {
        children();
        fbox(QX < 0 ? -20 : QX == 0 ? -20 : W / 2, QY < 0 ? -20 : QY == 0 ? -20 : D / 2, -1,
             QX < 0 ? W + 40 : W / 2 + 20, QY < 0 ? D + 40 : D / 2 + 20, 60);
    }
}
cut() {
    if (PART == "all" || PART == "body")    body();
    if (PART == "all" || PART == "roof")    roofpart();
    if (PART == "all" || PART == "porches") porches();
}
