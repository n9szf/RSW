// =====================================================================
//  MILWAUKEE ROAD - OTHELLO, WASH. ENGINE TERMINAL: ROUNDHOUSE, TURNTABLE AND SAND TOWER
//  Crew-change terminal at the east end of the Coast Division electrification (1920). Steam from
//  the east and electrics from the west shared the roundhouse and shop tracks; after 1955 it served
//  diesels and the Beverly helpers. Closed with the Pacific Extension in 1980. Gone; only
//  foundations were left by 2008 (r67northern blog).
//  KIT FILE, HO scale (1:87), made from OpenSCAD/Othello_Roundhouse.scad by make_roundhouse_kit.py.
//  Edit the master, not this file.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL from photos only (no plan or track map found).
//  Item 11 of Stations/Washington/Candidate_Structures_3.md.
//
//  KNOWN (photos)
//   - Aerial about 1955 (Dan Bolyard collection, milwelectric.org Othello tour): a fan-shaped
//     roundhouse of roughly ten stalls wrapping the west side of a turntable, a long shop building
//     behind it, locomotives standing on the radial tracks in front of the door wall.
//   - brownlg34 1976 (Flickr 5943348661): wood frame, drop siding painted a light colour and weathered,
//     tall door wall with a band of windows over the doors, swinging stall doors, small roof vents;
//     the roof falls from the door wall toward the outer wall. Concrete turntable pit with a
//     circle rail and a ladder recess in the pit wall.
//   - Blair Kooistra 4 Sep 1978 (Flickr 34279126352): turntable bridge with triangulated steel side
//     frames above the deck (a through bridge); the sand bin and its steel headframe behind.
//   - brownlg34 1976 (5604, album "OTHELLO__Lineside buildings"): sand tower = a cylindrical bin on a
//     heavy steel portal frame straddling the service track, knee braces, two swinging sand spouts.
//     PNR Archive WWA-0398 (about 1958) shows the same bin and a taller steel elevator frame beside it.
//   - brownlg34 "OTHELLO SHOPS from the sand tower, Aug 1980": the service tracks with plank sanding
//     walkways, the shop building beyond.
//  ESTIMATE (no drawing found - check if MPL or a track map turns up)
//   - 10 stalls at 10 degrees; door wall 62 ft and outer wall 177 ft from the turntable centre
//     (115 ft stalls); door wall plate 26 ft, outer wall 19 ft; doors 14 x 17 ft; window band 5 ft;
//     windows; pits; vents; the office annex on the stall-1 end (16 x 22 ft).
//   - Turntable 100 ft (common Milwaukee size for the big electrics and 2-6-6-2s; not confirmed),
//     pit 5 ft deep, side frames 7 ft high.
//   - Sand tower: bin 13 ft across, 18 ft tall, bottom 24 ft above the rail; portal columns 18 ft apart
//     across the track; elevator frame 56 ft; sand house 20 x 40 ft. Where everything stands on the
//     ground (the site could not be identified on Google Earth, 9 Dec 2026).
//   - All colours: weathered light gray siding, dark gray trim and roof (RSW defaults).
//
//  Coordinates: FEET, origin = turntable centre, z = 0 grade. Bearings are compass-style in this
//  local frame (0 = +y, 90 = +x). Rail top is 0.95 ft above grade. Pits go below grade.
//  Uses the shared depot builder ../../../_common/rsw_depot.scad for SCALE, ft(), paint(), window().
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" | "roundhouse" | "stall" (with STALL = 1..N) | "annex" | "turntable" | "bridge" | "pit" |
//        "tracks" | "sand" (sand tower and sand house, assembled)
//        kit parts, laid out for printing and cut to BED (SECTION = n prints piece n alone):
//        "kit_stall" (walls and doors of stall STALL), "kit_roof" (roof of stall STALL), "kit_annex",
//        "kit_annex_roof", "kit_pit", "kit_bridge", "kit_sand_frame", "kit_sand_bin", "kit_sand_elevator",
//        "kit_sand_house",
//        "kit_sand_house_roof"
//  PAINT works as in the other station files (one colour at a time, for the Blender script).
// =====================================================================
SCALE   = 87;
PART    = "all";
STALL   = 1;
SECTION = 0;
BED     = 240;
COL_CONC = "#B3AEA2"; COL_RAIL = "#5A4A40"; COL_TIES = "#4A3A2C";
COL_BALL = "#77736B"; COL_FLOOR = "#4F4B46"; COL_GROUND = "#6A6354";
// ---- shared builder rsw_depot.scad copied in (kit files stand alone) ----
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

// ---- end of shared builder ----
FLOOR = 0;

OPEN_DOORS = [2, 5, 6];   // stalls drawn with their doors swung open
SITE  = false;            // true adds a cinder yard pad ("ground") for renders
TT_BEARING = 35;          // turntable bridge heading (lined up with the sand tower lead)

PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["sash", COL_SASH], ["brick", COL_BRICK],
          ["concrete", COL_CONC], ["rail", COL_RAIL], ["ties", COL_TIES], ["ballast", COL_BALL],
          ["floor", COL_FLOOR], ["ground", COL_GROUND], ["iron", "#2B2B2B"], ["tank", "#6E6E6A"]];

// ---- plan (feet) - all estimates, see header ----
N     = 10;     STEP = 10;            // stalls, stall angle
B1    = 170;                          // bearing of stall 1 (south end); stall 10 = 260 (fan wraps the west side)
RIN   = 62;     ROUT = 177;  RDEEP = ROUT - RIN;   // door wall and outer wall radius
PIN   = 26;     POUT = 19;            // wall plate at the door wall and at the outer wall (roof falls outward)
OV    = 1.5;                          // roof overhang
FOUND_H = 1.5;                        // concrete sill wall above grade
DOOR_W = 14;    DOOR_H = 17;          // stall door opening
TR_H  = 5;                            // window band over the doors
PIT_L = 80;     PIT_W = 4;   PIT_D = 3.5;  PIT_IN = 12;  // pit length, inside width, depth, start inside the door
TT_LEN = 100;   TT_R = 51;   TT_D = 5;                   // turntable
LEADS = [35, 55];  LEAD_L = 230;      // lead and service track off the east side
SAND_LEAD = 35; SAND_AT = 150;        // sand tower straddles this lead, this far from the turntable centre
GAUGE = 4.92;   RAIL_Z = 0.5;  RAIL_H = 0.45;
H = STEP / 2;

function brg(i) = B1 + (i - 1) * STEP;
function pl(r) = PIN + (POUT - PIN) * (r - RIN) / RDEEP;          // wall plate at radius r
function P(r, s) = [r * cos(H), s * r * sin(H)];                  // stall corner, s = +1 / -1 side (stall frame)
module at_brg(b) rotate([0, 0, 90 - b]) children();               // +x of children points along bearing b
module fpoly(pts, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
module fcyl(r, z0, h, fn = 120) translate([0, 0, ft(z0)]) cylinder(r = ft(r), h = ft(h), $fn = fn);
module fcyl2(r1, r2, z0, h, fn = 48) translate([0, 0, ft(z0)]) cylinder(r1 = ft(r1), r2 = ft(r2), h = ft(h), $fn = fn);
module frod(A, B, d, fn = 8) hull() { translate([ft(A[0]), ft(A[1]), ft(A[2])]) sphere(d = ft(d), $fn = fn);
                                      translate([ft(B[0]), ft(B[1]), ft(B[2])]) sphere(d = ft(d), $fn = fn); }

// box along a wall line A -> B (2D, feet); top goes from za at A to zb at B; t thick, centred on the line
module wall_seg(A, B, z0, za, zb, t) {
    d = B - A; L = norm(d);
    translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, atan2(d[1], d[0])]) hull() {
        translate([0, -ft(t / 2), ft(z0)]) cube([0.01, ft(t), ft(za - z0)]);
        translate([ft(L) - 0.01, -ft(t / 2), ft(z0)]) cube([0.01, ft(t), ft(zb - z0)]);
    }
}
// place a child drawn in the x-z plane at fraction s of A -> B, on the RIGHT face of the travel
module on_seg(A, B, s, t) {
    d = B - A; Q = A + s * d;
    translate([ft(Q[0]), ft(Q[1]), 0]) rotate([0, 0, atan2(d[1], d[0])]) translate([0, -ft(t / 2) - 0.02, 0]) rotate([90, 0, 0]) children();
}

// ---- track ----------------------------------------------------------------------
module track(x0, x1, ties = true, ballast = true) {
    if (ties) paint("ties") for (x = [x0 + 0.6 : 2 : x1 - 0.3]) fbox(x, -4.25, 0, 0.6, 8.5, RAIL_Z);
    if (ties && ballast) paint("ballast") fbox(x0, -5.5, 0, x1 - x0, 11, 0.32);
    paint("rail") for (s = [-1, 1]) fbox(x0, s * GAUGE / 2 - 0.15, RAIL_Z, x1 - x0, 0.3, RAIL_H);
}

// ---- one stall in its own frame: +x out along the stall track, +y = side s = +1 ----------------
module stall_walls(i) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H); wdoor = 2 * RIN * sin(H);
    paint("foundation") {
        wall_seg(Eo, Wo, 0, FOUND_H, FOUND_H, 1.2);
        if (i == 1) wall_seg(Wo, Wi, 0, FOUND_H, FOUND_H, 1.2);
        if (i == N) wall_seg(Ei, Eo, 0, FOUND_H, FOUND_H, 1.2);
    }
    // outer wall: drop siding, three windows
    paint("walls") wall_seg(Eo, Wo, FOUND_H, POUT, POUT, 0.6);
    for (s = [0.2, 0.5, 0.8]) on_seg(Eo, Wo, s, 0.6) window(4, 7, 7);
    // end walls on the end stalls, windows every 14 ft, the top following the roof slope
    if (i == 1) { paint("walls") wall_seg(Wo, Wi, FOUND_H, POUT, PIN, 0.6);
                  for (k = [0 : 7]) on_seg(Wo, Wi, (k + 0.5) / 8, 0.6) window(4, 7, 7); }
    if (i == N) { paint("walls") wall_seg(Ei, Eo, FOUND_H, PIN, POUT, 0.6);
                  for (k = [0 : 7]) on_seg(Ei, Eo, (k + 0.5) / 8, 0.6) window(4, 7, 7); }
    // door wall: posts, window band over the doors, siding between
    dpost = (wdoor - DOOR_W) / 2;
    zb = DOOR_H + 1.5;                                     // bottom of the window band
    paint("trim") for (s = [1, -1]) translate([ft(xi - 0.6), s > 0 ? ft(wdoor / 2 - dpost) : -ft(wdoor / 2), 0]) cube([ft(1.2), ft(dpost), ft(PIN)]);
    paint("trim") wall_seg(Wi, Ei, DOOR_H, DOOR_H + 0.8, DOOR_H + 0.8, 1.0);               // door head
    paint("walls") wall_seg(Wi, Ei, DOOR_H + 0.8, zb, zb, 0.6);
    paint("glass") wall_seg(P(RIN, 1) - [0.1, 0], P(RIN, -1) - [0.1, 0], zb, zb + TR_H, zb + TR_H, 0.3);
    paint("sash") {
        for (k = [0 : 5]) on_seg(Wi, Ei, k / 5, 0.7) translate([-ft(0.2), ft(zb), 0]) cube([ft(0.4), ft(TR_H), ft(0.1)]);
        for (z = [zb, zb + TR_H / 2 - 0.1, zb + TR_H - 0.2]) wall_seg(Wi, Ei, z, z + 0.25, z + 0.25, 0.7);
    }
    paint("walls") wall_seg(Wi, Ei, zb + TR_H, PIN, PIN, 0.6);
    // doors (closed or swung open), glazed upper panels, battens and a brace
    open = PART != "kit_stall" && len([for (o = OPEN_DOORS) if (o == i) 1]) > 0;   // kit doors print closed
    for (s = [1, -1]) translate([ft(xi - 0.6), ft(s * DOOR_W / 2), 0]) rotate([0, 0, open ? -s * 100 : 0]) {
        paint("doors") translate([-ft(0.3), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) cube([ft(0.3), ft(DOOR_W / 2), ft(DOOR_H)]);
        paint("glass") translate([-ft(0.34), s > 0 ? -ft(DOOR_W / 2) + ft(0.7) : ft(0.7), ft(11.5)]) cube([ft(0.05), ft(DOOR_W / 2 - 1.4), ft(4)]);
        paint("trim") translate([-ft(0.4), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) {
            for (z = [0.3, 8, 11]) translate([0, 0, ft(z)]) cube([ft(0.12), ft(DOOR_W / 2), ft(0.5)]);
            hull() { translate([0, ft(0.2), ft(0.9)]) cube([ft(0.1), ft(0.5), ft(0.5)]);
                     translate([0, ft(DOOR_W / 2 - 0.7), ft(7.5)]) cube([ft(0.1), ft(0.5), ft(0.5)]); }
        }
    }
    // interior posts on the stall line (shared with the next stall)
    if (i < N) paint("trim") for (r = [RIN + 29, RIN + 58, RIN + 87])
        translate([ft(P(r, -1)[0]) - ft(0.42), ft(P(r, -1)[1]) - ft(0.42), 0]) cube([ft(0.83), ft(0.83), ft(pl(r))]);
}
RJ = RIN + PIT_IN + PIT_L - 14;       // roof vent over the stack of an engine headed in
module stall_roof(i, fascia = true) {
    paint("roof") hull() for (r = [RIN - OV, ROUT + OV], s = [1, -1]) {
        q = P(r, s); e = (i == 1 && s > 0) || (i == N && s < 0) ? s * 1 : 0;
        translate([ft(q[0]), ft(q[1] + e), ft(pl(r) + 0.2)]) cube([0.02, 0.02, ft(0.6)]);
    }
    if (fascia) paint("trim") wall_seg(P(RIN - OV, 1), P(RIN - OV, -1), pl(RIN - OV) - 0.6, pl(RIN - OV) + 0.25, pl(RIN - OV) + 0.25, 0.3);   // fascia
    paint("iron") {                                        // short round vent (1976 photo: small vents only)
        translate([ft(RJ * cos(H)), 0, ft(pl(RJ) + 0.2)]) cylinder(r = ft(1.2), h = ft(3.8), $fn = 24);
        translate([ft(RJ * cos(H)), 0, ft(pl(RJ) + 4)]) cylinder(r1 = ft(1.2), r2 = ft(2), h = ft(0.8), $fn = 24);
        translate([ft(RJ * cos(H)), 0, ft(pl(RJ) + 4.8)]) cylinder(r = ft(2), h = ft(0.3), $fn = 24);
    }
}
module stall_floor(i) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H);
    paint("floor") difference() {
        fpoly([Wi, Wo, Eo, Ei], -0.5, 0.5);
        fbox(xi + PIT_IN - 1, -PIT_W / 2 - 1, -1, PIT_L + 2, PIT_W + 2, 2);
    }
    paint("concrete") difference() {
        fbox(xi + PIT_IN - 1, -PIT_W / 2 - 1, -PIT_D - 0.5, PIT_L + 2, PIT_W + 2, PIT_D + 0.5);
        fbox(xi + PIT_IN, -PIT_W / 2, -PIT_D, PIT_L, PIT_W, PIT_D + 1);
    }
    track(xi - 1, xi + PIT_IN, true, false);
    paint("ties") for (s = [-1, 1]) fbox(xi + PIT_IN - 1, s * GAUGE / 2 - 0.4, 0, PIT_L + 2, 0.8, RAIL_Z);
    paint("rail") for (s = [-1, 1]) fbox(xi + PIT_IN, s * GAUGE / 2 - 0.15, RAIL_Z, ROUT * cos(H) - xi - PIT_IN - 6, 0.3, RAIL_H);
    paint("ties") fbox(ROUT * cos(H) - 5, -3, 0, 1, 6, 2.5);                                    // bumper block
}
module stall(i) { stall_floor(i); stall_walls(i); stall_roof(i); }
module stall_at(i) at_brg(brg(i)) stall(i);

// ---- office annex against the stall-1 end wall, by the door wall (1976 photo) ----------------------
AX = [16, 22, 17];          // along the end wall, out from it, wall height at the roundhouse (estimate)
module annex_local(roof_on = true) {          // x along the end wall from the door wall, +y outward
    paint("foundation") fbox(0, 0.3, 0, AX[0], AX[1], 0.6);
    paint("walls") difference() {
        hull() { fbox(0, 0.3, 0.6, AX[0], 0.1, AX[2] - 0.6); fbox(0, AX[1] + 0.2, 0.6, AX[0], 0.1, AX[2] - 3.6); }
        fbox(0.6, 0.9, 0.5, AX[0] - 1.2, AX[1] - 1.2, AX[2]);
    }
    for (z = [3, 11]) {                                    // two floors of windows on the turntable side and the end
        translate([-ft(0.02), ft(AX[1] / 2 + 0.3), 0]) rotate([90, 0, -90]) window(3, 5, z);
        translate([ft(AX[0] / 2), ft(AX[1] + 0.32), 0]) rotate([90, 0, 180]) window(3, 5, z);
    }
    translate([-ft(0.02), ft(5), 0]) rotate([90, 0, -90]) translate([-ft(1.5), 0, 0]) paint("doors") cube([ft(3), ft(7.5), ft(0.1)]);
    if (roof_on) paint("roof") hull() {
        fbox(-0.8, 0.3, AX[2] - 0.1, AX[0] + 1.6, 0.1, 0.5);
        fbox(-0.8, AX[1] + 1.2, AX[2] - 3.4, AX[0] + 1.6, 0.1, 0.5);
    }
}
module annex() at_brg(brg(1)) rotate([0, 0, H]) translate([ft(RIN + 0.5), ft(0.3), 0]) annex_local();

// ---- turntable pit and through-frame bridge -----------------------------------------------
module pit() {
    paint("concrete") difference() {
        fcyl(TT_R + 1.5, -TT_D - 0.5, TT_D + 0.5);
        fcyl(TT_R, -TT_D, TT_D + 1);
    }
    paint("ballast") fcyl(TT_R, -TT_D, 0.3);
    paint("concrete") fbox(-4, -4, -TT_D, 8, 8, 1.5);                                         // centre pier
    paint("rail") translate([0, 0, ft(-TT_D + 0.3)]) rotate_extrude($fn = 160)               // circle rail
        translate([ft(TT_LEN / 2 - 1.5) - ft(0.15), 0]) square([ft(0.3), ft(RAIL_H)]);
}
module bridge() at_brg(TT_BEARING) bridge_local();
FH = 7;          // side frame height above the deck (estimate)
module bridge_local(trucks = true) {         // along +x, centred on the pivot
    zt = 0.05; gd = 3.5; yb = 6.2;
    paint("iron") for (s = [-1, 1]) {
        fbox(-TT_LEN / 2, s * yb - 0.4, zt - gd, TT_LEN, 0.8, gd);                         // girder under the deck
        fbox(-TT_LEN / 2, s * yb - 0.5, zt, TT_LEN, 1.0, 0.5);                              // bottom chord
        // side frame: deepest over the centre, sloping down to the ends (Kooistra 1978)
        hull() { fbox(-TT_LEN / 2 + 14, s * yb - 0.45, FH - 0.6, TT_LEN - 28, 0.9, 0.6);
                 fbox(-TT_LEN / 2 + 13.5, s * yb - 0.45, FH - 0.6, 0.1, 0.9, 0.6); }
        for (e = [-1, 1]) frod([e * (TT_LEN / 2 - 1), s * yb, 0.4], [e * (TT_LEN / 2 - 14), s * yb, FH - 0.3], 0.8, 6);   // end posts
        for (k = [0 : 7]) {                                                                  // Warren diagonals and posts
            x0 = -TT_LEN / 2 + 14 + k * (TT_LEN - 28) / 8; x1 = x0 + (TT_LEN - 28) / 8;
            frod([k % 2 ? x0 : x1, s * yb, 0.4], [k % 2 ? x1 : x0, s * yb, FH - 0.4], 0.45, 6);
            fbox(x0 - 0.2, s * yb - 0.25, 0.4, 0.4, 0.5, FH - 0.6);
        }
        fbox(TT_LEN / 2 - 14 - 0.2, s * yb - 0.25, 0.4, 0.4, 0.5, FH - 0.6);
    }
    paint("iron") for (x = [-TT_LEN / 2 + 14 : (TT_LEN - 28) / 4 : TT_LEN / 2 - 13]) fbox(x - 0.25, -yb, FH - 0.6, 0.5, 2 * yb, 0.5);   // overhead struts
    paint("ties") for (x = [-TT_LEN / 2 + 0.4 : 1.6 : TT_LEN / 2 - 0.3]) fbox(x, -5, zt, 0.6, 10, RAIL_Z - zt);
    paint("ties") fbox(-TT_LEN / 2, -5.5, RAIL_Z - 0.05, TT_LEN, 11, 0.05);
    paint("rail") for (s = [-1, 1]) fbox(-TT_LEN / 2, s * GAUGE / 2 - 0.15, RAIL_Z, TT_LEN, 0.3, RAIL_H);
    paint("trim") fbox(-3, yb + 0.5, zt, 6, 5, 7.5);                                       // operator's cab on the side
    if (trucks) paint("iron") {
        for (e = [-1, 1]) fbox(e * (TT_LEN / 2 - 1.5) - 1.5, -yb - 0.5, -TT_D + 0.3 + RAIL_H, 3, 2 * yb + 1, zt - gd + TT_D - 0.3 - RAIL_H);
        fbox(-2.5, -2.5, -TT_D + 1.5, 5, 5, zt - gd + TT_D - 1.5);
    }
}

// ---- approach and lead tracks ---------------------------------------------------------------
module tracks() {
    for (i = [1 : N]) at_brg(brg(i)) track(TT_R + 0.6, RIN * cos(H) - 1);
    for (b = LEADS) at_brg(b) track(TT_R + 0.6, TT_R + LEAD_L);
}

// ---- sand tower (diesel era, 1950s-1980) and dry-sand house -----------------------------------
// local frame: x along the service track, track centre on y = 0, z = 0 grade
SB_R = 6.5; SB_Z = 24; SB_H = 18;     // bin radius, bin bottom above grade, bin height
SP_Y = 9;   SP_X = 5;   SP_H = 24;    // portal columns at x = +/-SP_X, y = +/-SP_Y
module sand_frame() paint("iron") {
    for (x = [-SP_X, SP_X], y = [-SP_Y, SP_Y]) {
        fbox(x - 0.6, y - 0.6, 0, 1.2, 1.2, SP_H);                                    // built-up columns
        fbox(x - 1.2, y - 1.2, 0, 2.4, 2.4, 0.4);                                      // base plates
    }
    for (x = [-SP_X, SP_X]) {
        fbox(x - 0.7, -SP_Y - 0.8, SP_H - 2, 1.4, 2 * SP_Y + 1.6, 2);                  // cross girders over the track
        for (y = [-SP_Y, SP_Y]) frod([x, y, SP_H - 7], [x, y - sign(y) * 4, SP_H - 2], 0.6, 6);   // knee braces
    }
    for (y = [-SP_Y, SP_Y]) {
        fbox(-SP_X - 0.6, y - 0.5, SP_H - 1.5, 2 * SP_X + 1.2, 1, 1.5);               // side beams
        frod([-SP_X, y, 3], [SP_X, y, SP_H - 3], 0.4, 6); frod([SP_X, y, 3], [-SP_X, y, SP_H - 3], 0.4, 6);   // X bracing
    }
    fbox(-SP_X - 0.6, -SP_Y - 0.8, SP_H, 2 * SP_X + 1.2, 2 * SP_Y + 1.6, 0.4);        // deck plate under the bin
}
module sand_bin() {
    paint("tank") {
        fcyl2(1.2, SB_R, SP_H + 0.4, SB_Z - SP_H - 0.4);                                // cone bottom
        fcyl(SB_R, SB_Z, SB_H, 48);
        fcyl2(SB_R + 0.3, 1.2, SB_Z + SB_H, 3);                                         // cone roof
    }
    paint("iron") {
        for (a = [0 : 45 : 359]) translate([ft((SB_R + 0.6) * cos(a)), ft((SB_R + 0.6) * sin(a)), ft(SB_Z + SB_H)]) cylinder(r = ft(0.12), h = ft(3.5), $fn = 6);
        translate([0, 0, ft(SB_Z + SB_H + 3.3)]) rotate_extrude($fn = 48) translate([ft(SB_R + 0.6), 0]) square([ft(0.2), ft(0.2)]);   // railing
        // sand spouts: telescoping pipes swung out over the track from the cone bottom (two)
        for (s = [-1, 1]) { frod([s * 1, 0, SP_H - 0.2], [s * 8, 0, 17], 0.9, 8); frod([s * 8, 0, 17], [s * 9, 0, 15.5], 0.6, 8); }
    }
}
// elevator frame beside the bin (PNR WWA-0398): a tall steel lattice column carrying the sand pipe
EL_H = 56;
module sand_elevator() paint("iron") translate([ft(SP_X + 4), ft(SP_Y + 1.5), 0]) {
    for (x = [0, 3], y = [0, 3]) fbox(x - 0.2, y - 0.2, 0, 0.4, 0.4, EL_H);
    for (z = [4 : 6 : EL_H - 2]) { fbox(-0.2, -0.2, z, 3.4, 3.4, 0.25); frod([0, 0, z], [3, 0, z + 6], 0.2, 4); frod([0, 3, z], [3, 3, z + 6], 0.2, 4); }
    fbox(-1, -1, EL_H, 5, 5, 3);                                                        // head house
    frod([1.5, 1.5, EL_H], [-SP_X - 3, -SP_Y - 1.5, SB_Z + SB_H + 1.5], 0.8, 8);        // sand pipe down to the bin top
}
SH = [40, 20, 12];          // dry-sand house: length, width, wall height (estimate)
SH_Y = -26;                 // its track-side wall, off the service track
module sand_house(roof_on = true) translate([ft(-SH[0] / 2), ft(SH_Y - SH[1]), 0]) {
    depot(blocks = [[0, SH[0], 0, SH[1], SH[2], roof_on ? 0.5 : 0, roof_on ? 1 : 5, 1.2, 0]],
          doors  = [[10, 1, 8, 9, 1], [28, 0, 3.5, 7.5, 0]],
          wins   = [[20, 1, 3, 4, 5], [32, 1, 3, 4, 5], [10, 0, 3, 4, 5]]);
    if (roof_on) paint("iron") translate([ft(30), ft(SH[1] / 2), 0]) cylinder(r = ft(0.9), h = ft(SH[2] + 10), $fn = 16);   // drier stack
}
module sand(roof_on = true) {
    sand_frame(); sand_bin(); sand_elevator(); sand_house(roof_on);
    paint("ties") for (s = [-1, 1]) fbox(-30, s * 7.5 - 1.5, 0, 60, 3, 0.7);          // plank walkways (1980 photo)
}
module sand_at() at_brg(SAND_LEAD) translate([ft(SAND_AT), 0, 0]) sand();

module site() paint("ground") difference() {
    union() { fcyl(ROUT + 30, -6.5, 6.5, 180); at_brg(SAND_LEAD) fbox(TT_R, -60, -6.5, LEAD_L + 20, 110, 6.5); }
    fcyl(TT_R + 1.4, -7, 8);
    for (i = [1 : N]) at_brg(brg(i)) fbox(RIN * cos(H) + PIT_IN - 0.9, -PIT_W / 2 - 0.9, -7, PIT_L + 1.8, PIT_W + 1.8, 8);
}

// ---- kit -------------------------------------------------------------------------------------
module tiles(ex, ey, ez = 0) {          // ez > 0: also cut into layers when taller than the bed
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));  nz = ez > 0 ? max(1, ceil(ft(ez) / BED)) : 1;
    echo(str(PART, " ", STALL, ": ", nx * ny * nz, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall",
             nz > 1 ? str(", cut into ", nz, " layers") : ""));
    for (i = [0 : nx - 1], j = [0 : ny - 1], l = [0 : nz - 1]) {
        k = l * nx * ny + j * nx + i + 1;
        zc = nz > 1 ? ft(ez / nz) : 2000;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8 + l * (ft(ex) + 20), j * 8, -l * zc] : [-ft(i * ex / nx), -ft(j * ey / ny), -l * zc])
                intersection() {
                    children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), nz > 1 ? l * zc - (l == 0 ? 1 : 0) : -1]) cube([ft(ex / nx), ft(ey / ny), nz > 1 ? zc + (l == 0 ? 1 : 0) : 2000]);
                }
    }
}
RSLOPE = atan((PIN - POUT) / (RDEEP * cos(H)));
SX0 = RIN * cos(H) - OV - 2;  SXL = ROUT + OV + 2 - SX0;  SY = ROUT * sin(H) + 3;   // stall frame box
module kit() {
    if (PART == "kit_stall") tiles(SXL, 2 * SY, PIN + 0.5) translate([-ft(SX0), ft(SY), 0]) stall_walls(STALL);
    // the roof is turned to lie flat on the bed (it falls 7 ft over the stall), vent up
    if (PART == "kit_roof") tiles(SXL, 2 * SY) translate([-ft(SX0), ft(SY), 0]) translate([ft(SX0), 0, 0]) rotate([0, -RSLOPE, 0])
        translate([-ft(SX0), 0, -ft(pl(SX0 / cos(H)) + 0.2)]) stall_roof(STALL, false);   // fascia: glue on a strip
    if (PART == "kit_annex") tiles(AX[0] + 2, AX[1] + 2) translate([ft(1), 0, 0]) annex_local(false);
    if (PART == "kit_annex_roof") tiles(AX[0] + 4, AX[1] + 3) translate([ft(2), 0, -ft(AX[2] - 3.6)]) intersection() {
        annex_local(true); fbox(-2, 0, AX[2] - 3.6, AX[0] + 4, AX[1] + 3, 4); }
    if (PART == "kit_pit") tiles(2 * TT_R + 3, 2 * TT_R + 3) translate([ft(TT_R + 1.5), ft(TT_R + 1.5), ft(TT_D + 0.5)]) pit();
    if (PART == "kit_bridge") tiles(TT_LEN, 2 * 6.7 + 6) translate([ft(TT_LEN / 2), ft(7.2), ft(3.45)])
        bridge_local(false);                                                                     // end trucks and bearing stand in the pit
    if (PART == "kit_sand_frame") tiles(2 * SP_X + 4, 2 * SP_Y + 4, SP_H + 0.5) translate([ft(SP_X + 2), ft(SP_Y + 2), 0]) sand_frame();
    if (PART == "kit_sand_bin") tiles(2 * SB_R + 22, 2 * SB_R + 2) translate([ft(SB_R + 11), ft(SB_R + 1), -ft(SP_H + 0.4)]) sand_bin();
    if (PART == "kit_sand_elevator") tiles(EL_H + 4, 8) translate([ft(EL_H + 3), ft(1), ft(1)]) rotate([0, -90, 0]) intersection() {
        translate([-ft(SP_X + 4), -ft(SP_Y + 1.5), 0]) sand_elevator(); fbox(-2, -2, 0, 8, 8, EL_H + 3); }   // printed lying down
    if (PART == "kit_sand_house") tiles(SH[0] + 4, SH[1] + 4) translate([ft(SH[0] / 2 + 2), ft(SH[1] + 2 - SH_Y), 0]) sand_house(false);
    if (PART == "kit_sand_house_roof") tiles(SH[0] + 4, SH[1] + 4) translate([ft(2), ft(2), -ft(SH[2] - 0.6)])
        roof(0, SH[0], 0, SH[1], SH[2], 0.5, 1, 1.2);
}

if (PART == "all" || PART == "roundhouse") { for (i = [1 : N]) stall_at(i); annex(); }
if (PART == "stall") stall(STALL);
if (PART == "annex") annex();
if (PART == "all" || PART == "turntable" || PART == "pit") pit();
if (PART == "all" || PART == "turntable" || PART == "bridge") bridge();
if (PART == "all" || PART == "tracks") tracks();
if (PART == "all") sand_at();
if (PART == "sand") sand();
if (SITE) site();
if (len(PART) > 4 && PART[0] == "k" && PART[1] == "i" && PART[2] == "t") kit();
echo(str("Othello roundhouse at 1:", SCALE, ": stall depth ", round(ft(RDEEP)), " mm, turntable pit ",
         round(ft(2 * TT_R + 3)), " mm across, bridge ", round(ft(TT_LEN)), " mm, sand bin top ",
         round(ft(SB_Z + SB_H + 3)), " mm"));
