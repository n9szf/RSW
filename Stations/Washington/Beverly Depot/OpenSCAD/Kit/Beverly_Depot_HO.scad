// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Beverly_Depot.scad
//  MILWAUKEE ROAD - BEVERLY, WASH. DEPOT (Coast Division, east end of the Columbia River bridge)
//  Chicago, Milwaukee & Puget Sound Ry. 20 x 60 ft "Lombard Type" passenger and freight depot,
//  drawing WA 228, 2 Aug 1909 (J.J. Harding): "This plan to be used at Beverly, Kittitas, Doty",
//  with an inset "Arrangement at Beverly" (rooms reversed: waiting room, ticket office, freight
//  room). Later a long low gable wing was added on the east (waiting-room) end; it is in a 1964
//  photo and stood to the end. Line closed March 1980; depot torn down late 1990s / early 2000s.
//  Rib Side Works, 9 Dec 2026.
//
//  SOURCES
//   [M] MPL MilwRoad 8510 (WA 228, compound 8513; 8511 office, 8512 partitions). Dimensioned plan:
//       60'-0" x 20'-0"; track side from the freight end: freight door 6'-0" x 8'-0" at 13'-0", vestibule
//       door 2'-10" x 7'-6" (24 x 40 glass) at 29'-0", bay 9'-0" x 3'-0" from 33'-6", window 47'-4",
//       waiting-room door 2'-10" x 7'-6" at 52'-0", window 56'-8". Town side: freight door at 13'-0",
//       windows at 38'-0", 48'-6", 55'-6". Rooms: freight 26'-0", vestibule 6'-0" x 15'-0" behind a
//       lattice partition, ticket office 12'-0", waiting room 16'-0". 4-light 14 x 36 sash (2 over 2),
//       sills 3'-0" above the floor, 11'-0" clear ceiling, 1/4 pitch (6 in 12) roof, 5'-6" eaves on
//       3'-6" x 4'-0" knee brackets, 1x10 gable boards with battens and pointed feet, open gable truss
//       (4 x 6 king post, struts and collar), V-board wainscot, 6 in bevel siding, flue 12 x 12 on the
//       office / waiting-room partition, track centre 22'-0" from the wall, platform 17'-9" wide about
//       12 in below the floor. "High window 4 lts 15 x 24 for Beverly" in the freight end, 7'-6" up.
//   [P] Photos: Bruce Black 1971 (Flickr 26808512138, colour, track side); Tom Gildersleeve Nov 1964
//       (Flickr 53909455080); brownlg34 1976 / 1984 / 1989 (Flickr milwest_vistas); Bill Edgar Nov 1979
//       (railpictures.net 725807 track side, 752437 west end, 752436 east end); Kooistra Oct 1979;
//       Weed Route Aug 1980; PNRA WWA-0385 (c.1975).
//  KNOWN from [P]: depot south of the main line (track side faces north); freight room at the WEST end
//   (the Beverly high window shows in the 1979 west-end view); green roof, white body, dark blue-gray
//   wainscot and bay skirt (1971); tall stovepipe on the brick chimney; train-order semaphore on a tall pole
//   with a side ladder in front of the bay; east wing: lower gable roof, short eaves, siding to the ground, track side
//   window, window, door, window, window; east gable has a door and a long boarded high opening.
//  ESTIMATE (to check): floor 1'-9" and wall plate 13'-3" above grade (scaled from the end elevation),
//   bracket spacing, the WHOLE EAST WING (50 x 20 ft, plate 10.5 ft, 7/12 pitch, openings, interior,
//   date added - photo-scaled only), its town-side openings, semaphore mast size, all colours,
//   furniture.
//
//  x along the track, x = 0 FREIGHT (west) end, y = 0 town (south) side, track (north) side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = 1909 as built (WA 228, no wing), RSW standard light gray / dark gray (ESTIMATE colours).
//  ERA 2 = 1964-1980 (east wing, white / blue-gray / green roof from the 1971 colour photo).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    depot  "wall_track", "wall_town", "end_freight", "end_east", "bay", "floor", "interior",
//           "roof" (print 2), "truss" (print 2), "chimney"
//    wing   "wing_track", "wing_town", "wing_end", "wing_roof" (print 2), "wing_floor", "wing_interior"
//    site   "platform", "signal"
//    ("interior" / "wing_interior" = floor, partitions and furniture; use instead of "floor" / "wing_floor").
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole, 1 = roofs and chimney off, 2 = also cut every wall at 7.5 ft above the floor.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
INTERIOR = 1;
CUT     = 0;
NAME    = "BEVERLY";
WING    = ERA == 2 ? 1 : 0;
COL_WAIN   = ERA == 2 ? "#4C5A66" : "#55585A";   // wainscot and bay skirt (new paints are set before the include)
COL_GABLE  = ERA == 2 ? "#DCD9CF" : "#BDBDB6";   // gable boards, frieze
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
COL_LINING = "#D8CCA6";  COL_FLOOR = "#9C7A52";  COL_FURN = "#6B4A2E";  COL_IRON = "#2B2B2B";   // interior
COL_PIPE   = "#6E6B66";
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


COL_BODY   = ERA == 2 ? "#DCD9CF" : "#BDBDB6";   // bevel siding above the wainscot
COL_TRIM   = ERA == 2 ? "#E8E6DE" : "#55585A";   // casings, corner boards, brackets, fascia
COL_SASH   = COL_TRIM;
COL_ROOF   = ERA == 2 ? "#566F52" : "#5A5048";   // green asphalt shingles 1971 / weathered cedar
COL_DOOR   = ERA == 2 ? "#4C5A66" : "#55585A";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["gable", COL_GABLE], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["pipe", COL_PIPE],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON]];

L = 60;  W = 20;  TW = 0.5;            // outside length, width [M], wall thickness
FLOOR = 1.75;                          // floor above grade (scaled)
WAINT = FLOOR + 3;                     // wainscot cap = window sills, 3'-0" above the floor [M]
PLATE = 13.25;                         // wall plate above grade (scaled; 11'-0" clear ceiling [M])
R = 0.5;  A = atan(R);  T = 0.5;  RT = T / cos(A);      // 1/4 pitch = 6 in 12 [M]
OV = 5.5;  RAKE = 5.5;                                  // eaves and gable overhang [M]
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
SOFF  = PLATE;                         // underside of the rafters at the wall line
BAYX = [33.5, 42.5];  BAYD = 3;        // squared operator's bay, track side [M]
CHIM = [44, 9.5];                      // 12 x 12 flue on the office / waiting room partition [M]
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)
MUN = max(0.1, 0.3 * SCALE / 304.8);         // window muntin, ft (at least 0.3 mm)

// ---- openings: [x, side, w, h, sill, pair]  side 0 town, 1 track, 2 freight (west) end (x = y), 3 east end
SW = 2.5;  SH = 6.5;                   // 4-light 14 x 36 sash [M]
WINS = concat([
    [38.0, 0, SW, SH, WAINT, 0], [48.5, 0, SW, SH, WAINT, 0], [55.5, 0, SW, SH, WAINT, 0],      // town [M]
    [47.33, 1, SW, SH, WAINT, 0], [56.67, 1, SW, SH, WAINT, 0],                                  // track [M]
    [W / 2, 2, 5.6, 2.3, FLOOR + 7.5, 0]],                                                        // west end, Beverly high window [M]
    WING ? [] : [[6.5, 3, SW, SH, WAINT, 0], [13.5, 3, SW, SH, WAINT, 0]]);                      // east end (covered by the wing)
// doors: [x, side, w, h, type]  type 0 passenger with transom, 4 panelled freight door with transom
DOORS = concat([[13, 0, 6, 8, 4], [13, 1, 6, 8, 4], [29, 1, 2.83, 7.5, 0], [52, 1, 2.83, 7.5, 0]],
        WING ? [[11, 3, 2.83, 7.5, 0]] : []);                           // ERA 2: door into the wing (ESTIMATE)

module FT() scale(304.8 / SCALE) children();

// ---- windows (2 over 2) and doors, x-z plane, z outward -------------------------------------------
module win2(w, h, sill, lights = 2) {
    translate([-ft(w) / 2, ft(sill), 0]) {
        paint("glass") cube([ft(w), ft(h), ft(0.06)]);
        paint("sash") {
            translate([-ft(0.4), -ft(0.4), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.4)]);            // sill
            translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.55), ft(0.3)]);              // head
            for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h), ft(0.25)]); // casing
            if (lights == 2) {
                translate([0, ft(h) / 2 - ft(0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]);        // meeting rail
                translate([ft(w / 2 - MUN / 2), 0, 0]) cube([ft(MUN), ft(h), ft(0.12)]);         // centre muntin
            } else if (lights > 2) for (k = [1 : lights - 1]) translate([ft(w * k / lights - MUN / 2), 0, 0]) cube([ft(MUN), ft(h), ft(0.12)]);
            else translate([0, ft(h) / 2 - ft(0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]);
        }
    }
}
module win_any(w, h, sill, pair) {
    if (h < 3) win2(w, h, sill, 4);                    // the Beverly high window: 4 lights side by side
    else if (pair) for (s = [-1, 1]) translate([s * ft(w / 2 + 0.3), 0, 0]) win2(w, h, sill);
    else win2(w, h, sill);
}
// double panelled freight door with a 4-light transom [M]
module freight_door(w, h) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") difference() {
        cube([ft(w), ft(h), ft(0.2)]);
        for (i = [0, 1], j = [0, 1]) translate([ft(0.45 + i * w / 2), ft(0.6 + j * (h / 2 - 0.2)), ft(0.12)])
            cube([ft(w / 2 - 0.9), ft(h / 2 - 1.0), 1]);
    }
    paint("glass") translate([0, ft(h + 0.25), 0]) cube([ft(w), ft(1.4), ft(0.06)]);
    paint("trim") {
        for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h + 2.0), ft(0.3)]);
        translate([-ft(0.4), ft(h + 1.65), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.35)]);
        translate([0, ft(h), 0]) cube([ft(w), ft(0.25), ft(0.3)]);                                  // transom bar
        for (k = [1 : 3]) translate([ft(w * k / 4) - ft(MUN / 2), ft(h), 0]) cube([ft(MUN), ft(1.65), ft(0.15)]);
        translate([ft(w) / 2 - ft(0.06), 0, 0]) cube([ft(0.12), ft(h), ft(0.3)]);
    }
}
module any_door(w, h, type) { if (type == 4) freight_door(w, h); else door(w, h, type); }

// ---- wall slabs, wall frame: u along the wall, v up, outside face at w = 0, inside +w ---------
FRZ = 0.75;                            // frieze board under the eaves [M]
module wall_shape(len, gable, plate = PLATE, r = R) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, plate], [len / 2, plate + r * len / 2], [0, plate]]);
    else polygon([[0, 0.5], [len, 0.5], [len, plate], [0, plate]]);
}
module wall_slab(len, gable, wain = true, plate = PLATE, r = R) difference() {
    linear_extrude(TW) wall_shape(len, gable, plate, r);
    for (v = [(wain ? WAINT : 0.5) + 0.5 : 0.5 : plate - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);   // 6 in bevel siding
    if (wain) for (u = [0.33 : 0.33 : len - 0.1]) translate([u, 0.9, -0.01]) cube([0.04, WAINT - 1.2, GROOVE]);   // V-board wainscot
}
// 1x10 gable boards with 1x4 battens and pointed feet [M]
module gable_boards(len) intersection() {
    union() {
        for (u = [0 : 0.83 : len]) {
            translate([u + 0.05, PLATE + 0.6, -0.12]) cube([0.73, 30, 0.12]);
            translate([u + 0.415, PLATE + 0.6, -0.12]) rotate([0, 0, 45]) translate([-0.26, -0.26, 0]) cube([0.52, 0.52, 0.12]);
            translate([u - 0.08, PLATE + 0.35, -0.2]) cube([0.16, 30, 0.1]);                       // batten
        }
    }
    translate([0, 0, -1]) linear_extrude(2) polygon([[0, PLATE], [len, PLATE], [len / 2, PLATE + R * len / 2 - 0.1]]);
}
// knee bracket (3'-6" x 4'-0" [M]) in the wall frame: post on the wall, strut out to the rafter
module knee(u, vtop, reach, slope = 0, drop = 4) {
    hull() { translate([u - 0.17, vtop - drop, -0.35]) cube([0.34, drop - 0.05, 0.35]); }
    hull() { translate([u - 0.15, vtop - drop + 0.4, -0.5]) cube([0.3, 0.3, 0.2]);
             translate([u - 0.15, vtop - slope * (reach - 0.5) - 0.5, -reach + 0.4]) cube([0.3, 0.3, 0.2]); }
    hull() { translate([u - 0.15, vtop - 0.4, -0.35]) cube([0.3, 0.35, 0.35]);
             translate([u - 0.15, vtop - slope * reach - 0.4, -reach]) cube([0.3, 0.35, 0.3]); }
}
module wall_painted(len, gable, braces = []) {
    paint("wainscot") intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, WAINT, 3]); }
    paint("walls")    intersection() { wall_slab(len, gable); translate([-1, WAINT, -1]) cube([len + 2, PLATE - WAINT, 3]); }
    if (gable) {
        paint("gable") intersection() { wall_slab(len, true); translate([-1, PLATE, -1]) cube([len + 2, 40, 3]); }
        paint("gable") gable_boards(len);
    }
    paint("trim") {
        translate([-0.1, WAINT - 0.3, -0.22]) cube([len + 0.2, 0.3, 0.22]);           // wainscot cap
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);                  // water table
        for (u = [-0.16, len - 0.5]) translate([u, 0.5, -0.18]) cube([0.66, PLATE - 0.5, 0.18]);   // corner boards
        translate([-0.1, PLATE - FRZ, -0.18]) cube([len + 0.2, FRZ, 0.18]);            // frieze board
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])   // rake board on the wall
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
        for (b = braces) knee(b, SOFF - 0.05, 3.5, gable ? 0 : R);
    }
}
// place a wall-frame child on a face (outside at the face) of a box [x0, len, y0, wid]
module face(side, B = [0, L, 0, W]) {
    x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3];
    if (side == 0) FT() translate([x0, y0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([x0 + l, y0 + w, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([x0, y0 + w, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([x0 + l, y0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()
GBR = [0.35, W - 0.35];                             // brackets at the corners under the rakes
LBR_TOWN  = [0.35, 8.5, 17, 25.5, 34, 42.5, 51, L - 0.35];                 // brackets along the eaves (scaled)
LBR_TRACK = [0.35, 8.5, 15.8, 27.8, 34.5, 43.5, 51.5, L - 0.35];           // u from the east end, clear of bay and doors

// ---- bay: squared, one storey, under the main eave [M] -----------------------------------------
BAYH = PLATE - R * BAYD - 0.2;          // top of the bay, under the main eave
module bay_body() FT() {
    xb = BAYX[0]; bw = BAYX[1] - BAYX[0];
    paint("wainscot") difference() {
        translate([xb, W - 0.01, 0.5]) cube([bw, BAYD, WAINT - 0.5]);
        for (u = [xb + 0.33 : 0.33 : xb + bw - 0.1]) translate([u, W + BAYD - GROOVE + 0.01, 0.9]) cube([0.04, 1, WAINT - 1.2]);
    }
    paint("walls") difference() {
        translate([xb, W - 0.01, WAINT]) cube([bw, BAYD, BAYH - WAINT]);
        for (v = [WAINT + 0.5 : 0.5 : BAYH - 0.2]) translate([xb - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
    }
    paint("trim") {
        translate([xb - 0.15, W, WAINT - 0.3]) cube([bw + 0.3, BAYD + 0.2, 0.3]);
        translate([xb - 0.15, W, 0.5]) cube([bw + 0.3, BAYD + 0.15, 0.5]);
        translate([xb - 0.15, W, BAYH - FRZ]) cube([bw + 0.3, BAYD + 0.15, FRZ]);
        for (u = [xb - 0.15, xb + bw - 0.35]) translate([u, W + BAYD - 0.35, 0.5]) cube([0.5, 0.5, BAYH - 0.5]);
        translate([xb - 0.1, W, BAYH - 0.05]) cube([bw + 0.2, BAYD + 0.1, 0.15]);              // bay top
    }
    for (k = [-2.9, 2.9]) translate([xb + bw / 2 + k, W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        win2(SW, SH - 0.6, WAINT);
    for (s = [0, 1]) translate([s ? xb + bw + 0.01 : xb - 0.01, W + BAYD / 2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8)
        win2(1.2, SH - 0.6, WAINT, 1);
}

// ---- roof: two flat panels with shingle courses, fascia, barge boards and rafter tails --------
MS  = (W / 2 + OV) / cos(A) + 0.05;    // slope length ridge to eave
OVS = OV / cos(A);
MLR = L + 2 * RAKE;
module roof_panel(Lr, S, ovs = OVS, rake = RAKE, tails = true) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.1]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.15, -0.55]) cube([Lr, 0.15, 0.55]);                                 // fascia
        for (u = [0, Lr - 0.3]) translate([u, 0, -0.7]) cube([0.3, S, 0.7]);                    // barge boards
        if (tails) for (u = [rake + 0.2 : 1.33 : Lr - rake]) translate([u, S - ovs, -0.35]) cube([0.15, ovs - 0.15, 0.35]);  // rafter tails
    }
}
// panel frame: x along the track from xa, y down-slope from the line (yc, ztop), z up out of the roof
module slope_place(xa, yc, ztop, s, ang) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-ang, 0, 0]) translate([0, 0, -ft(T)]) children();
module main_roof() for (s = [0, 1]) slope_place(-RAKE, W / 2, RIDGE, s, A) roof_panel(MLR, MS);
module ridge_cap() FT() paint("roof") translate([-RAKE, W / 2 - 0.35, RIDGE - 0.1]) cube([MLR, 0.7, 0.3]);
// open gable truss at each barge end: 4 x 6 king post, two struts, collar tie [M]
KP = 4.0;
module truss_flat() {   // x = across the building, y = up, 0.35 ft thick
    kz = RIDGE - RT;
    linear_extrude(0.35) {
        translate([W / 2 - 0.2, kz - KP]) square([0.4, KP]);
        for (s = [-1, 1]) hull() { translate([W / 2 - 0.15, kz - KP + 0.6]) square(0.3);
            translate([W / 2 + s * 3.6 - 0.15, kz - R * 3.6 - 0.35]) square(0.3); }
        translate([W / 2 - 6.0, kz - KP - 0.1]) square([12.0, 0.4]);
        for (s = [-1, 1]) hull() { translate([W / 2 - 0.2, kz - 0.45]) square(0.45);
            translate([W / 2 + s * 6.2 - 0.2, kz - R * 6.2 - 0.45]) square(0.45); }
    }
}
// both trusses are kept in ERA 2: the 1979 east view shows the east one above the wing roof
module trusses_all() FT() paint("trim") for (gx = [-RAKE + 0.3, L + RAKE - 0.65]) translate([gx, 0, 0]) rotate([90, 0, 90]) truss_flat();

// ---- chimney: brick stack on the partition, stovepipe on top in ERA 2 ---------------------------
CHTOP = RIDGE + 1.0;
module chimney() FT() {
    paint("chimney") difference() {
        union() { translate([CHIM[0] - 0.67, CHIM[1] - 0.67, PLATE]) cube([1.33, 1.33, CHTOP - PLATE]);
                  translate([CHIM[0] - 0.85, CHIM[1] - 0.85, CHTOP - 0.4]) cube([1.7, 1.7, 0.4]); }
        translate([CHIM[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)
            polygon([[-5, -5], [W / 2, -5], [W / 2, PLATE + RT + R * W / 2 - 0.05], [-5, PLATE + RT + R * (-5) - 0.05]]);
    }
    if (ERA == 2) paint("pipe") translate([CHIM[0], CHIM[1], CHTOP]) {
        cylinder(r = 0.3, h = 5.5, $fn = 16);
        translate([0, 0, 5.5]) cylinder(r1 = 0.45, r2 = 0.15, h = 0.5, $fn = 16);
        cylinder(r1 = 0.6, r2 = 0.3, h = 0.8, $fn = 16);
    }
}

// ---- name boards on the gable ends (the east board moves to the wing in ERA 2) ----------------
module board(len, v0) {     // v0 = bottom of the board
    paint("sign") translate([len / 2 - 4.2, v0, -0.3]) cube([8.4, 1.4, 0.3]);
    paint("letters") translate([len / 2, v0 + 0.7, -0.4])
        linear_extrude(0.12) text(NAME, size = 0.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module boards() { face(2) board(W, PLATE - 0.9); if (!WING) face(3) board(W, PLATE - 0.9); }   // on the frieze, under the gable boards [P]

// ---- track platform: planks 17'-9" wide, top 12 in below the floor [M] ------------------------
PLX = WING ? [-12, L + 50 + 14] : [-12, L + 26];       // x0, length
PLW = 17.75;  PLH = FLOOR - 1;
module platform() FT() paint("platform") difference() {
    union() { translate([PLX[0], W, 0]) cube([PLX[1], PLW, PLH]);
              for (x = [29, 52]) translate([x - 2, W, 0]) cube([4, 1.4, PLH + 0.5]); }
    translate([BAYX[0] - 0.01, W - 0.01, -1]) cube([BAYX[1] - BAYX[0] + 0.02, BAYD + 0.02, 3]);
    for (y = [W + 0.85 : 0.85 : W + PLW - 0.2]) translate([PLX[0] - 1, y, PLH - 0.04]) cube([PLX[1] + 2, 0.05, 1]);
}

// ---- train-order semaphore: single pole with a side ladder, in front of the bay [P] (ESTIMATE size) ---
SIG = [38, W + 6.5];  SIGH = 30;
module signal() FT() {
    translate([SIG[0], SIG[1], 0]) {
        paint("foundation") translate([-1, -1, 0]) cube([2, 2, PLH + 0.3]);
        paint("iron") {
            cylinder(r1 = 0.35, r2 = 0.22, h = SIGH, $fn = 16);                                  // single steel pole [P]
            translate([0, 0, SIGH]) cylinder(r = 0.3, h = 0.4, $fn = 12);
            translate([0, 0, SIGH + 0.4]) cylinder(r = 0.12, h = 1.2, $fn = 8);
            for (z = [SIGH - 2.5, SIGH - 5.5]) translate([0, 0.35, z - 0.6]) cube([0.5, 0.2, 1.2]);   // spectacles
            for (z = [PLH + 1 : 1 : SIGH - 1]) translate([-0.3, -0.62, z]) cube([0.6, 0.05, 0.05]);      // ladder rungs (town side)
            for (x = [-0.32, 0.27]) translate([x, -0.62, PLH]) cube([0.05, 0.05, SIGH - PLH]);
            for (z = [PLH + 2 : 4 : SIGH - 1]) translate([-0.04, -0.62, z]) cube([0.08, 0.45, 0.08]);   // stand-offs to the pole
        }
        for (s = [-1, 1], z = [SIGH - 2.5, SIGH - 5.5]) translate([0, 0.55, z])        // two blades, one each way
            mirror([s < 0 ? 1 : 0, 0, 0]) {
                paint("sign") translate([0.3, 0, -0.25]) cube([4.2, 0.08, 0.5]);
                paint("letters") translate([3.2, -0.01, -0.25]) cube([0.4, 0.1, 0.5]);   // stripe
            }
    }
}

// ---- the depot body ----------------------------------------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false, LBR_TOWN);
    face(1) wall_painted(L, false, LBR_TRACK);
    face(2) wall_painted(W, true, GBR);
    face(3) wall_painted(W, true, WING ? [] : GBR);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) win_any(o[2], o[3], o[4], o[5]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) any_door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}

// ---- east wing (ERA 2, ESTIMATE throughout) -----------------------------------------------------
WL = 50;  WX = L;  WFL = 1.25;  WPL = 10.5;  WR = 7 / 12;  WA = atan(WR);  WOV = 1.25;  WRK = 1.0;
WRIDGE = WPL + T / cos(WA) + WR * W / 2;
WB = [WX, WL, 0, W];
WSH = 5.5;  WSILL = WFL + 3;
// [u, side, w, h, sill]: side 1 track / 0 town with u from the EAST end; side 3 = east gable with u = y from the town side
WWINS = [[6.2, 1, SW, WSH, WSILL], [17.2, 1, SW, WSH, WSILL], [37.2, 1, SW, WSH, WSILL], [45.7, 1, SW, WSH, WSILL],
         [8, 0, SW, WSH, WSILL], [25, 0, SW, WSH, WSILL], [42, 0, SW, WSH, WSILL],
         [14.5, 3, 6.5, 1.6, WFL + 6.4]];
WDOORS = [[27.6, 1, 3, 7], [6.2, 3, 3, 7]];
function wx(u) = WX + WL - u;                         // wing x from u (east end = 0)
module wing_wall(len, gable) {
    paint("walls") difference() {
        linear_extrude(TW) wall_shape(len, gable, WPL, WR);
        for (v = [1.0 : 0.5 : WPL + 20]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);
    }
    paint("trim") {
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);
        for (u = [-0.16, len - 0.5]) translate([u, 0.5, -0.18]) cube([0.66, WPL - 0.5, 0.18]);
        if (!gable) translate([-0.1, WPL - 0.6, -0.18]) cube([len + 0.2, 0.6, 0.18]);
        else for (s = [0, 1]) translate(s ? [len, WPL] : [0, WPL]) mirror([s, 0])
            rotate([0, 0, WA]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(WA), 0.45, 0.15]);
    }
}
module wing_door(w, h) translate([-ft(w) / 2, ft(WFL), 0]) {
    paint("doors") difference() { cube([ft(w), ft(h), ft(0.15)]);
        translate([ft(0.4), ft(h * 0.55), ft(0.08)]) cube([ft(w - 0.8), ft(h * 0.35), 1]); }
    paint("glass") translate([ft(0.4), ft(h * 0.55), ft(0.04)]) cube([ft(w - 0.8), ft(h * 0.35), ft(0.06)]);
    paint("trim") {
        for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + 0.35), ft(0.25)]);
        translate([-ft(0.35), ft(h), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.3)]);
        translate([ft(w / 2 - MUN / 2), ft(h * 0.55), 0]) cube([ft(MUN), ft(h * 0.35), ft(0.12)]);
        translate([0, ft(h * 0.725 - MUN / 2), 0]) cube([ft(w), ft(MUN), ft(0.12)]);
    }
}
module wing_body() {
    face(0, WB) wing_wall(WL, false);
    face(1, WB) wing_wall(WL, false);
    face(3, WB) wing_wall(W, true);
    for (o = WWINS) on_face(WB, o[1] == 3 ? o[0] : wx(o[0]), o[1]) win_any(o[2], o[3], o[4], 0);
    for (o = WDOORS) on_face(WB, o[1] == 3 ? o[0] : wx(o[0]), o[1]) wing_door(o[2], o[3]);
    face(3, WB) board(W, WPL + 0.8);
    paint("foundation") FT() translate([WX, 0, 0]) cube([WL, W, 0.5]);
}
WMS = (W / 2 + WOV) / cos(WA) + 0.05;
WMLR = WL + WRK;
module wing_roof() for (s = [0, 1]) slope_place(WX, W / 2, WRIDGE, s, WA) roof_panel(WMLR, WMS, WOV / cos(WA), WRK, false);

// ---- assembled ----------------------------------------------------------------------------------
module everything_low() { body(); interior(); if (WING) { wing_body(); wing_interior(); } }
module assembled() {
    if (CUT == 2) intersection() { everything_low(); fbox(-30, -30, -1, L + WL + 60, W + 60, FLOOR + 7.5); }
    else everything_low();
    if (CUT == 0) { main_roof(); ridge_cap(); trusses_all(); chimney(); if (WING) wing_roof(); }
    platform();
    if (ERA == 2) signal();
}

// ---- interior [M] (furniture ESTIMATE) ----------------------------------------------------------
CEIL = FLOOR + 11;                     // 11'-0" clear [M]
PT = 0.4;
// opening list in wall-u: [u centre, w, h, bottom, kind 0 window / 1 door]
function opens(side) = concat(
    [for (o = WINS) if (o[1] == side) [side == 1 ? L - o[0] : side == 2 ? W - o[0] : o[0], o[2], o[3], o[4], 0]],
    [for (o = DOORS) if (o[1] == side) [side == 1 ? L - o[0] : side == 2 ? W - o[0] : o[0], o[2], o[3], FLOOR, 1]]);
module lining_wall(side, len, op, bay = false) face(side) {
    paint("lining") difference() {
        translate([TW, FLOOR, TW]) cube([len - 2 * TW, CEIL - FLOOR, 0.06]);
        for (o = op) translate([o[0] - o[1] / 2, o[3], TW - 0.1]) cube([o[1], o[2], 0.3]);
        if (bay) translate([L - BAYX[1] + 0.6, WAINT, TW - 0.1]) cube([BAYX[1] - BAYX[0] - 1.2, SH, 0.3]);
    }
    for (o = op) translate([o[0] - o[1] / 2, o[3], TW + 0.02]) {
        if (o[4] == 0) { paint("glass") cube([o[1], o[2], 0.04]);
                         paint("sash") { translate([0, o[2] / 2 - 0.08, 0]) cube([o[1], 0.16, 0.12]);
                                         for (u = [-0.3, o[1]]) translate([u, -0.3, 0]) cube([0.3, o[2] + 0.6, 0.12]);
                                         translate([-0.3, -0.35, 0]) cube([o[1] + 0.6, 0.35, 0.3]); } }
        else paint("doors") cube([o[1], o[2], 0.12]);
    }
    if (bay) translate([L - BAYX[1] + 0.6, WAINT, TW + 0.02]) paint("glass") cube([BAYX[1] - BAYX[0] - 1.2, SH, 0.04]);
}
module linings() {
    lining_wall(0, L, opens(0));
    lining_wall(1, L, opens(1), true);
    lining_wall(2, W, opens(2));
    lining_wall(3, W, opens(3));
}
// partition across the building at x; doors [[y, w]]; tw = ticket window centre y (0 = none)
module partition(x, doors, tw = 0, y0 = TW, y1 = W - TW, h = CEIL - FLOOR) {
    paint("lining") difference() {
        translate([x - PT / 2, y0, FLOOR]) cube([PT, y1 - y0, h]);
        for (d = doors) translate([x - 1, d[0] - d[1] / 2, FLOOR - 0.1]) cube([2, d[1], 7.1]);
        if (tw) translate([x - 1, tw - 2, FLOOR + 3.4]) cube([2, 4, 2.6]);
    }
    paint("furniture") {
        for (d = doors) { for (s = [-1, 1]) translate([x - PT / 2 - 0.08, d[0] + s * (d[1] / 2 + 0.15) - 0.15, FLOOR]) cube([PT + 0.16, 0.3, 7.3]);
                          translate([x - PT / 2 - 0.08, d[0] - d[1] / 2 - 0.3, FLOOR + 7]) cube([PT + 0.16, d[1] + 0.6, 0.3]); }
        translate([x - PT / 2 - 0.08, y0, FLOOR]) cube([PT + 0.16, y1 - y0, 0.5]);
        if (tw) { translate([x - 1.4, tw - 2.2, FLOOR + 3.3]) cube([2.8, 4.4, 0.2]);
                  for (k = [-1.8 : 0.4 : 1.85]) translate([x - 0.05, tw + k - 0.04, FLOOR + 3.5]) cube([0.1, 0.08, 2.5]); }
    }
}
// lattice partition of 2 x 4 studs and 1 5/8 in square pickets at 4 1/2 in [M]
module lattice(x, y0, y1, door) {
    paint("furniture") {
        for (y = [y0 : 1.33 : y1]) translate([x - 0.15, y, FLOOR]) cube([0.3, 0.17, CEIL - FLOOR]);
        for (z = [FLOOR, FLOOR + 3.1, FLOOR + 7, CEIL - 0.3]) translate([x - 0.15, y0, z]) cube([0.3, y1 - y0, 0.3]);
        for (y = [y0 : 0.375 : y1]) if (!(y > door[0] - door[1] / 2 && y < door[0] + door[1] / 2)) {
            translate([x - 0.07, y, FLOOR + 3.4]) cube([0.14, 0.14, CEIL - FLOOR - 3.7]);
            translate([x - 0.15, y, FLOOR + 0.3]) cube([0.3, 0.1, 2.8]);                 // boarded lower part
        }
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();
module wall_bench(x0, y0, len, dir, fl = FLOOR) {   // dir: 0 back toward -y, 1 back toward +y, 2 back toward +x
    paint("furniture") rotate_about(x0, y0, dir == 2 ? 90 : dir == 1 ? 180 : 0) {
        translate([x0, y0, fl + 1.4]) cube([len, 1.6, 0.15]);
        translate([x0, y0, fl + 1.55]) cube([len, 0.15, 1.6]);
        for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, fl]) cube([0.2, 1.6, 1.4]);
    }
}
module stove(x, y, px, fl = FLOOR) paint("iron") {
    translate([x, y, fl]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        cylinder(r = 0.22, h = 6.2, $fn = 12); }
    hull() { translate([x, y, fl + 6.2]) sphere(r = 0.22, $fn = 12); translate([px, y, fl + 6.2]) sphere(r = 0.22, $fn = 12); }
    translate([x - 1.6, y - 1.6, fl]) cube([3.2, 3.2, 0.06]);
}
module interior_fit() FT() {
    paint("floor") difference() {
        translate([TW + 0.01, TW + 0.01, 0.5]) cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, FLOOR - 0.5]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        translate([TW + 0.6, TW + 0.6, 0]) cube([L - 2 * TW - 1.2, W - 2 * TW - 1.2, FLOOR - 0.4]);
    }
    partition(26, [[2.8, 2.67]]);                                     // freight room | office (door in the town-side strip)
    partition(44, [[8.0, 2.67]], 12.5);                               // office | waiting room, ticket window
    paint("lining") translate([26, 5 - PT / 2, FLOOR]) cube([6, PT, CEIL - FLOOR]);   // vestibule back wall (15'-0" from the track wall)
    lattice(32, 5, W - TW, [8, 2.67]);                                // lattice between vestibule and office
    // ticket office: telegraph table across the bay, desk on the lattice, counter, chair, safe
    paint("furniture") {
        translate([BAYX[0] + 0.6, W - TW - 1.8, FLOOR + 2.5]) cube([BAYX[1] - BAYX[0] - 1.2, 1.8 + BAYD - 0.6, 0.15]);
        for (u = [BAYX[0] + 0.7, BAYX[1] - 0.9]) translate([u, W - TW - 1.7, FLOOR]) cube([0.2, 1.6 + BAYD - 0.6, 2.5]);
        translate([BAYX[0] + 3.6, W - TW - 3.8, FLOOR]) { cube([1.3, 1.3, 1.5]); translate([0, 0, 1.5]) cube([1.3, 0.15, 1.5]); }
        translate([32.2, 8.5, FLOOR]) { cube([2.5, 6, 2.6]); translate([-0.1, -0.1, 2.6]) cube([2.7, 6.2, 0.12]); }   // 6'-0" desk on the lattice
        translate([42.6, 10.3, FLOOR]) cube([1.2, 4.5, 3.2]);                                                    // counter under the ticket window
        translate([36, TW + 0.1, FLOOR]) cube([3.5, 1.4, 6.5]);                                                  // shelves / ticket case
    }
    paint("iron") translate([39.5, TW + 0.2, FLOOR]) cube([2.4, 2.2, 3.6]);                                   // safe
    // waiting room: benches round the walls [M plan], stove by the flue
    wall_bench(44.8, TW + 0.05, 12.5, 0);
    wall_bench(L - TW - 0.05, TW + 2.2, WING ? 7.5 : 15, 2);
    wall_bench(48.5, W - TW - 0.05, 3.5, 1);
    stove(47.5, 9.5, 44.3);
    // freight room: platform scale, crates, barrels
    paint("furniture") {
        translate([16, 7, FLOOR]) cube([6, 4.5, 0.12]);
        translate([15.4, 8.5, FLOOR]) { cube([0.4, 0.4, 4.6]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[1, 1, 2.5, 2, 2], [1, 3.5, 2, 2, 1.6], [3.6, 1, 2, 2.5, 2], [1, 15.5, 3, 3, 2.4], [4.4, 16.5, 2.5, 2, 1.8], [21, 15.5, 3, 3, 2.2]])
            translate([c[0], c[1], FLOOR]) cube([c[2], c[3], c[4]]);
        translate([1.2, 1.2, FLOOR + 2]) cube([2, 1.6, 1.4]);
        for (b = [[22, 2], [24.2, 2.2], [22.2, 4.2]]) translate([b[0], b[1], FLOOR]) cylinder(r = 1, h = 2.9, $fn = 20);
    }
}
module interior() { if (INTERIOR) { linings(); interior_fit(); } }

// wing interior (ESTIMATE: storage / freight annex with one cross partition)
WCEIL = WPL - 0.4;
module wing_linings() {
    for (s = [0, 1]) face(s, WB) paint("lining") difference() {
        translate([TW, WFL, TW]) cube([WL - 2 * TW, WCEIL - WFL, 0.06]);
        for (o = WWINS) if (o[1] == s) translate([(s == 1 ? o[0] : WL - o[0]) - o[2] / 2, o[4], TW - 0.1]) cube([o[2], o[3], 0.3]);
        for (o = WDOORS) if (o[1] == s) translate([(s == 1 ? o[0] : WL - o[0]) - o[2] / 2, WFL, TW - 0.1]) cube([o[2], o[3], 0.3]);
    }
}
module wing_interior_fit() FT() {
    paint("floor") difference() {
        translate([WX + 0.01, TW + 0.01, 0.5]) cube([WL - TW - 0.02, W - 2 * TW - 0.02, WFL - 0.5]);
        for (u = [WX + 0.5 : 0.5 : WX + WL]) translate([u, -1, WFL - 0.03]) cube([0.04, W + 2, 1]);
    }
    paint("lining") difference() {
        translate([WX + 24 - PT / 2, TW, WFL]) cube([PT, W - 2 * TW, WCEIL - WFL]);
        translate([WX + 23, 10 - 1.4, WFL - 0.1]) cube([2, 2.8, 7.1]);
    }
    stove(WX + 37, 6, WX + 37, WFL);
    paint("furniture") {
        for (c = [[2, 1, 3, 3, 2.5], [2, 4.5, 2.5, 2.5, 2], [5.5, 1, 2.5, 2.5, 2.2], [2, 15, 4, 3, 2.6], [15, 16, 3, 3, 2.2]])
            translate([WX + c[0], c[1], WFL]) cube([c[2], c[3], c[4]]);
        translate([WX + 30, 14, WFL]) { cube([6, 3, 2.5]); translate([0, 0, 2.5]) cube([6, 3, 0.12]); }     // table
        for (b = [[10, 2], [12.2, 2.3]]) translate([WX + b[0], b[1], WFL]) cylinder(r = 1, h = 2.9, $fn = 20);
    }
}
module wing_interior() { if (INTERIOR) { wing_linings(); wing_interior_fit(); } }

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
OUT = 4.0;                             // how far trim and brackets stand off a wall
WEH = WPL + WR * W / 2 + 0.2;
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
    if (PART == "end_east") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.3), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.5, W, 0, BAYX[1] - BAYX[0] + 1, BAYD + 1, PLATE); }
    if (PART == "interior") tiles(L - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(0.5)]) interior_fit();
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "truss") FT() paint("trim") translate([0, -(RIDGE - RT - KP - 0.2), 0]) truss_flat();
    if (PART == "chimney") translate([0, 0, ft(CHTOP + (ERA == 2 ? 6 : 0))]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "platform") tiles(PLX[1], PLW + 1.4) translate([-ft(PLX[0]), -ft(W), 0]) platform();
    if (PART == "signal") translate([0, 0, ft(1.0)]) rotate([-90, 0, 0]) translate([-ft(SIG[0]), -ft(SIG[1]), 0]) signal();
    // wing
    if (PART == "wing_track") tiles(WL, WPL + 0.2)
        translate([ft(WX + WL), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { wing_body(); fbox(WX, W - TW, 0, WL - TW, TW + 2, WPL + 0.1); }
    if (PART == "wing_town") tiles(WL, WPL + 0.2)
        translate([-ft(WX), 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { wing_body(); fbox(WX, -2, 0, WL - TW, TW + 2, WPL + 0.1); }
    if (PART == "wing_end") tiles(WEH, W + 1.2)
        translate([ft(WEH), ft(0.6), -ft(WX + WL - TW)]) rotate([0, -90, 0])
            intersection() { wing_body(); fbox(WX + WL - TW, -0.6, 0, TW + 2, W + 1.2, WEH); }
    if (PART == "wing_roof") tiles(WMLR, WMS) translate([0, ft(WMS), ft(T)]) rotate([180, 0, 0]) roof_panel(WMLR, WMS, WOV / cos(WA), WRK, false);
    if (PART == "wing_interior") tiles(WL - TW, W - 2 * TW) translate([-ft(WX), -ft(TW), -ft(0.5)]) wing_interior_fit();
    if (PART == "wing_floor") tiles(WL - TW, W - 2 * TW) FT() paint("foundation") cube([WL - TW - 0.02, W - 2 * TW - 0.02, 0.4]);
}

if (PART == "all") assembled(); else kit();
echo(str("Beverly depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm, roof ", round(ft(MLR)), " x ", round(ft(2 * MS * cos(A))), " mm",
         WING ? str("; wing ", round(ft(WL)), " mm long, ridge ", round(ft(WRIDGE)), " mm") : ""));
