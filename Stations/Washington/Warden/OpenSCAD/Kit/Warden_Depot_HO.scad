// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Warden_Depot.scad
//  MILWAUKEE ROAD - WARDEN, WASH. DEPOT (Class A standard depot with living rooms, 76 ft)
//  Grant County, Pacific Extension between Othello and Lind (the unelectrified Othello-Avery gap);
//  junction for the Marcellus / Moses Lake branch. Built 1909. Agency closed 27 May 1975.
//  Survives: moved into town, now a community museum at 1801 W 1st St (46.969 N, 119.043 W).
//  Rib Side Works, 9 Dec 2026. Made from Marcellus_Depot.scad (same standard plan).
//
//  KNOWN
//   - Big Bend Railroad History blog, 3 and 5 July 2016 (photos by Norm Hochhalter, one 1973):
//     Warden had the Milwaukee "Class A" depot plan with living quarters for the agent; 24 x 76 ft,
//     the standard 24 x 44 ft passenger and living part plus a 32 ft freight room. The train-order
//     semaphore was replaced by a colour-light signal on the old mast. By 1973 a rear (town side)
//     window had been made shorter, apparently when the living-room ceilings were lowered.
//   - Sept 1975 photo (Cascade Rail Foundation, Oliver/Styles collection, milwelectric.org tour
//     day 9), from the west end: WARDEN board on the west gable, two windows in the west end,
//     shingled gable and frieze band over lap siding over a darker wainscot, knee braces under the
//     rakes and eaves, telegraph bay on the track side, two chimneys on the ridge, a three-light
//     colour-light head on a tall mast in front of the depot, a fuel-oil tank at the west end and a
//     bench on the platform. Light body, darker wainscot (black and white photo).
//   - Larry Myhre, Flickr 51577594526 (Sept 2021), track side at the museum: window, passenger door,
//     bay, small window, a boarded opening, long blank freight-room wall, freight door near the east
//     end - the Class A layout. Museum colours: cream body, light gray-green trim.
//   - Google Earth (2026): roof about 27.6 m long (= 76 ft + two 4 ft rakes, within the ruler error).
//   - Standard plan: MPL MilwRoad id 8469 (C.M.&St.P. Class A "Passenger and Freight Depot with
//     Living Rooms", Wakpala S.D. 1906, reference only - in copyright). 24 ft wide, passenger and
//     living part 43'-6", freight room variable; 6 in 12 gable roof on knee brackets; 14 ft studs,
//     12 ft ceilings; rooms: waiting room, ticket office with telegraph bay, bed room, sitting room,
//     kitchen, pantry, closet, freight room (see Marcellus_Depot.scad for the full list).
//     No Warden drawing at MPL (searched 9 Dec 2026).
//  ESTIMATE (flag)
//   - Every opening place (from the standard plan, checked by eye against the two photos), one
//     6 x 8 ft freight door each side, signal place and height (about 28 ft), platform size.
//   - INTERIOR LAYOUT (plan rooms, partition places scaled from the windows): waiting room 0-19 ft,
//     ticket office 19-30 ft with the bay, bed room and sitting room 30-37 ft, kitchen / pantry /
//     closet 37-43.5 ft, freight room 43.5-75.5 ft. Furniture is generic. The lowered window is the
//     town-side bed room window (ERA 2 and 3).
//   - Colours: ERA 1 buff / brown (guess), ERA 2 Milwaukee standard light gray body, dark gray trim and
//     wainscot, light sash (fits the 1975 photo; not confirmed in colour). ERA 3 from the 2021 photo.
//
//  x along the track, x = 0 WAITING-ROOM (WEST) end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = 1909-1940s (buff, semaphore, plank platform), ERA 2 = 1950s-1975 (gray, colour-light
//  signal on the old mast, fuel-oil tank, platform bench), ERA 3 = museum today (cream / gray-green,
//  no signal or platform).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_waiting", "end_freight", "floor", "roof" (print 2),
//    "roof_ties" (2 gable formers that hold the lift-off roof), "chimneys", "brackets", "platform",
//    "signal", "details" (oil tank and bench), "interior" (floor, partitions and furniture; use it
//    instead of "floor").
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roof, roof ties and chimneys off, 2 = also cut the walls 7.5 ft
//    above the floor (for looking in).
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
INTERIOR = 1;
CUT     = 0;
NAME    = "WARDEN";
FRT     = 32;       // freight room length, ft (Hochhalter / Big Bend: 76 ft overall)
// colours used by PAINTS must be set before the include (OpenSCAD evaluates PAINTS where the builder first sets it)
COL_WAIN   = ERA == 1 ? "#5B3F2A" : ERA == 2 ? "#55585A" : "#E6DFC8";   // wainscot: brown / dark gray / cream
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
COL_LINING = "#D8CCA6";  COL_FLOOR = "#9C7A52";  COL_FURN = "#6B4A2E";  COL_IRON = "#2B2B2B";  COL_BED = "#E4E0D4";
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


FLOOR = 1.8;  WAIN = 3.5;
COL_BODY  = ERA == 1 ? "#D8C48E" : ERA == 2 ? "#BDBDB6" : "#E6DFC8";    // buff / standard light gray / cream
COL_TRIM  = ERA == 1 ? "#5B3F2A" : ERA == 2 ? "#55585A" : "#A9B5A3";    // brown / dark gray / gray-green
COL_ROOF  = "#4B4946";  COL_DOOR = COL_TRIM;  COL_SASH = ERA == 1 ? "#5B3F2A" : ERA == 2 ? "#E4E2DA" : "#F2EFE6";
COL_PLAT  = ERA == 1 ? "#8A7A66" : "#7D7A74";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["wainscot", COL_WAIN], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON], ["bedding", COL_BED]];

PASS = 43.5;  L = PASS + FRT;  W = 24;  PLATE = 15.5;  R = 0.5;  OV = 5;  RAKE = 4;  T = 0.5;
A  = atan(R);  RT = T / cos(A);
RIDGE = PLATE + RT + R * W / 2;          // top of the roof at the ridge
WS = FLOOR + WAIN;  WH = 6.6;  WW = 3;   // window sill above grade, height, width (4 lts 14 x 36)
HEAD = WS + WH + 0.5;                    // top of the window head trim = bottom of the shingle frieze
FX = PASS + FRT / 2;                     // freight door centre
CHIMS = [21, 37.5];
PL = [-12, L + 30, 11, 1.5];             // platform: x0, length, width, height (track side)

MAIN = [0, L, 0, W, PLATE, R, 5, OV, 0];
WINS = concat(
    [for (x = [7.5, 30.25, 36.25]) [x, 1, WW, WH, WS]],                       // track side
    [for (x = [7.0, 14.1, 21.1, 28.3]) [x, 0, WW, WH, WS]],                   // town side
    [[35.8, 0, WW, ERA >= 2 ? 4.4 : WH, WS]],                                 // bed room: made shorter by 1973 (ERA 2, 3)
    [[7, 2, WW, WH, WS], [17, 2, WW, WH, WS],                                 // waiting-room end
     [W / 2, 3, 6.6, 2.2, WS + WH - 2.2]]);                                    // freight end, high band
DOORS = [[12.5, 1, 3.5, 7.5, 0], [41, 0, 3, 7, 0],                            // waiting room, kitchen
         [FX, 1, 6, 8, 1], [FX, 0, 6, 8, 1]];                                 // freight room
BAY = [24.25, 9.5, 3];                   // ticket-office telegraph bay, track side: x, width, depth

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }

// ---- eave knee brackets: every >= 6.5 ft where no opening is under them -----------------
OPEN = concat(WINS, DOORS);
function clear(x, s) = len([for (o = OPEN) if (o[1] == s && abs(x - o[0]) < o[2] / 2 + 0.7) 1]) == 0
                       && (s == 0 || abs(x - BAY[0]) > BAY[1] / 2 + 1.0);
function brk(s, x = 2, last = -99) = x > L - 2 ? [] :
    (clear(x, s) && x - last >= 6.5) ? concat([x], brk(s, x + 0.5, x)) : brk(s, x + 0.5, last);
BRK = [brk(0), brk(1)];
module bracket2d() {                     // knee brace in the (reach, z) plane, under the eave
    bar([0.15, PLATE - 4.6], [0.15, PLATE - 0.15], 0.3);
    bar([0.15, PLATE - 4.0], [3.4, PLATE - 3.4 * R - 0.15], 0.3);
    bar([0.15, PLATE - 0.15], [4.2, PLATE - 4.2 * R - 0.15], 0.3);
    translate([0.15, PLATE - 4.75]) circle(0.25, $fn = 12);                   // drop at the foot
}
GZ = PLATE + R * 1.5 - 0.15;             // underside of the rake 1.5 ft in from a corner
module gbracket2d() {                    // brace under the gable rake overhang
    bar([0.15, GZ - 3.8], [0.15, GZ], 0.3);
    bar([0.15, GZ - 3.2], [2.8, GZ], 0.3);
    bar([0.15, GZ], [3.6, GZ], 0.3);
}
module brackets() FT() paint("trim") {
    for (x = BRK[1]) translate([x - 0.15, W, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (x = BRK[0]) translate([x - 0.15, 0, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (y = [1.5, W - 1.5]) {
        translate([0, y - 0.15, 0]) rotate([90, 0, 180]) linear_extrude(0.3) gbracket2d();
        translate([L, y + 0.15, 0]) rotate([90, 0, 0]) linear_extrude(0.3) gbracket2d();
    }
}

// ---- telegraph bay (own module so it stays under the eave) -------------------------------
module op_bay() FT() {
    x = BAY[0]; w = BAY[1]; d = BAY[2]; top = PLATE - d * R - 0.3;
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.6, d], [-w / 2 + d * 0.6, d]];
    fw = w - 2 * d * 0.6;
    paint("walls") translate([x, W - 0.01, 0.5]) linear_extrude(top - 0.5) polygon(pts);
    paint("wainscot") translate([x, W - 0.01, 0.9]) linear_extrude(WS - 1.1) offset(delta = 0.06) polygon(pts);
    paint("trim") {
        translate([x, W, WS - 0.2]) linear_extrude(0.35) offset(delta = 0.15) polygon(pts);
        translate([x, W, top - 0.45]) linear_extrude(0.45) offset(delta = 0.2) polygon(pts);
        translate([x, W, 0.5]) linear_extrude(0.4) offset(delta = 0.15) polygon(pts);
    }
    paint("glass") translate([x - fw / 2 + 0.4, W + d - 0.04, WS]) cube([fw - 0.8, 0.12, WH - 0.4]);
    paint("sash") {
        translate([x - 0.12, W + d, WS]) cube([0.24, 0.12, WH - 0.4]);
        translate([x - fw / 2 + 0.4, W + d, WS + (WH - 0.4) / 2 - 0.08]) cube([fw - 0.8, 0.12, 0.16]);
    }
    for (s = [-1, 1]) {
        p0 = [s * w / 2, 0]; p1 = [s * (w / 2 - d * 0.6), d]; m = (p0 + p1) / 2;
        paint("glass") translate([x + m[0], W + m[1], WS]) rotate([0, 0, atan2(p1[1] - p0[1], p1[0] - p0[0])])
            translate([-0.8, -0.06, 0]) cube([1.6, 0.12, WH - 0.4]);
    }
}

// ---- wall dressing: vertical-board wainscot, shingle frieze band, shingled gables ---------
// drawn on a wall in its own (u along the wall, z up) plane, then placed on each face
module wain2d(len) for (u = [0 : 0.5 : len - 0.45]) translate([u + 0.03, 0.9]) square([0.44, WS - 0.2 - 0.9]);
module shingles(len, z0, z1) for (z = [z0 : 0.42 : z1 - 0.05])          // courses: thick butt, thin top
    hull() { translate([0, z, 0]) cube([len, 0.01, 0.1]); translate([0, min(z + 0.42, z1) - 0.01, 0]) cube([len, 0.01, 0.03]); }
module gable_shingles() intersection() {
    shingles(W, PLATE, PLATE + R * W / 2);
    linear_extrude(1) polygon([[0, PLATE], [W, PLATE], [W / 2, PLATE + R * W / 2 - 0.2]]);
}
module long_dress(len) { paint("wainscot") linear_extrude(0.07) wain2d(len); paint("walls") shingles(len, HEAD, PLATE); }
module dressing() FT() {
    translate([0, 0, 0]) rotate([90, 0, 0]) long_dress(L);                          // town face (-y)
    translate([L, W, 0]) rotate([90, 0, 180]) long_dress(L);                        // track face (+y)
    for (e = [0, 1]) translate(e ? [L, 0, 0] : [0, W, 0]) rotate([90, 0, e ? 90 : -90]) {
        paint("wainscot") linear_extrude(0.07) wain2d(W);
        paint("walls") { shingles(W, HEAD, PLATE); gable_shingles(); }
    }
}

// ---- gable ends: infill, apex drop, name board ---------------------------------------------
module gable_wall(x0) FT() paint("walls")
    translate([x0, 0, PLATE]) rotate([90, 0, 90]) linear_extrude(0.5) polygon([[0, 0], [W, 0], [W / 2, R * W / 2]]);
module gable_trim(e) FT() {              // e 0 waiting-room end (x = 0), 1 freight end (x = L)
    dx = e ? L + 0.1 : -0.25;
    paint("trim") {
        translate([dx, W / 2 - 0.2, PLATE + R * W / 2 - 3]) cube([0.15, 0.4, 2.9]);           // apex drop
        translate([dx, -0.1, HEAD - 0.1]) cube([0.15, W + 0.2, 0.35]);                         // frieze board
    }
    paint("sign") translate([e ? L + 0.1 : -0.25, W / 2 - 5, PLATE + 0.4]) cube([0.15, 10, 1.5]);
    paint("letters") translate([e ? L + 0.23 : -0.35, 0, 0]) rotate([90, 0, 90])
        linear_extrude(0.12) translate([W / 2, PLATE + 1.15]) mirror([e ? 0 : 1, 0])
            resize([min(9, 0.66 * len(NAME)), 0], auto = [true, true])
                text(NAME, size = 0.9, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module frieze_boards() FT() paint("trim") {      // board at the window heads along both long walls
    translate([-0.15, -0.2, HEAD - 0.1]) cube([L + 0.3, 0.2, 0.35]);
    translate([-0.15, W, HEAD - 0.1]) cube([L + 0.3, 0.2, 0.35]);
}

// ---- roof: flat panels with shingle courses, fascia and barge boards -----------------------
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.6]) cube([Lr, 0.22, 0.6]);
        translate([0, 0, -0.75]) cube([0.22, S, 0.75]);
        translate([Lr - 0.22, 0, -0.75]) cube([0.22, S, 0.75]);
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

// ---- platform -------------------------------------------------------------------------------
module platform() FT() paint("platform") difference() {
    translate([PL[0], W, 0]) cube([PL[1], PL[2], PL[3]]);
    if (ERA == 1) for (x = [PL[0] + 0.5 : 0.5 : PL[0] + PL[1] - 0.2]) translate([x, W - 1, PL[3] - 0.06]) cube([0.05, PL[2] + 2, 1]);
}

// ---- the depot body: the builder's solid block made hollow, openings cut through ------------
TW = 0.5;  LT = 0.06;                    // wall and inside lining thickness
CEIL = FLOOR + 12;                       // 12 ft ceilings (plan)
module shell() {
    depot(blocks = [MAIN], wins = WINS, doors = DOORS);
    op_bay();
    dressing();  frieze_boards();
    gable_wall(0);  gable_wall(L - 0.5);
    gable_trim(0);  gable_trim(1);
}
// openings through the wall (glass, sash and doors stay on the outside face)
module openings() FT() {
    for (o = WINS) {
        if (o[1] == 0) translate([o[0] - o[2] / 2, 0.005, o[4]]) cube([o[2], TW + 0.2, o[3]]);
        if (o[1] == 1) translate([o[0] - o[2] / 2, W - TW - 0.2, o[4]]) cube([o[2], TW + 0.195, o[3]]);
        if (o[1] == 2) translate([0.005, o[0] - o[2] / 2, o[4]]) cube([TW + 0.2, o[2], o[3]]);
        if (o[1] == 3) translate([L - TW - 0.2, o[0] - o[2] / 2, o[4]]) cube([TW + 0.195, o[2], o[3]]);
    }
    for (o = DOORS) {
        if (o[1] == 0) translate([o[0] - o[2] / 2, 0.005, FLOOR]) cube([o[2], TW + 0.2, o[3]]);
        if (o[1] == 1) translate([o[0] - o[2] / 2, W - TW - 0.2, FLOOR]) cube([o[2], TW + 0.195, o[3]]);
    }
    // opening into the telegraph bay and the hollow of the bay
    translate([BAY[0] - BAY[1] / 2 + 0.45, W - TW - 0.2, FLOOR]) cube([BAY[1] - 0.9, TW + 0.25, WS + WH - FLOOR]);
    let (w = BAY[1], d = BAY[2], top = PLATE - d * R - 0.3)
        translate([BAY[0], W - 0.05, FLOOR]) linear_extrude(top - 0.6 - FLOOR)
            offset(delta = -0.35) polygon([[-w / 2, -0.4], [w / 2, -0.4], [w / 2 - d * 0.6, d], [-w / 2 + d * 0.6, d]]);
}
// inside lining (plaster / beadboard) on the outside walls, floor to ceiling; it fills the space the
// wall cavity leaves, so wall and lining never share a face (shared faces rendered black in Blender)
module lining() FT() paint("lining") difference() {
    translate([TW, TW, FLOOR]) cube([L - 2 * TW, W - 2 * TW, CEIL - FLOOR]);
    translate([TW + LT, TW + LT, FLOOR - 1]) cube([L - 2 * (TW + LT), W - 2 * (TW + LT), CEIL]);
}
module body() {
    difference() {
        shell();
        fbox(TW, TW, 0.5, L - 2 * TW, W - 2 * TW, RIDGE);     // inside of the building
        openings();
    }
    difference() { lining(); openings(); }
}
// roof ties: one triangular former just inside each gable; glued under the roof so it lifts off
module roof_tie(x) FT() paint("trim") translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.4) difference() {
    polygon([[0.7, PLATE], [W - 0.7, PLATE], [W - 0.7, PLATE + R * 0.7], [W / 2, PLATE + R * W / 2 - 0.02], [0.7, PLATE + R * 0.7]]);
    offset(delta = -0.6) polygon([[0.7, PLATE], [W - 0.7, PLATE], [W - 0.7, PLATE + R * 0.7], [W / 2, PLATE + R * W / 2 - 0.02], [0.7, PLATE + R * 0.7]]);
}
TIEX = [0.65, L - 1.05];
module roof_set() { main_roof(); for (x = CHIMS) chimney(x); for (x = TIEX) roof_tie(x); }

// ---- train-order signal in front of the depot: ERA 1 two-arm semaphore, ERA 2 three-light colour-light
//      heads on the old mast (1975 photo), one facing each way along the line. ERA 3: gone.
SIGX = 31;  SIGY = W + 5;  SIGH = 28;
module signal() if (ERA < 3) FT() {
    paint("iron") translate([SIGX, SIGY, 0]) {
        cylinder(r = 0.3, h = SIGH, $fn = 16);
        translate([0, 0, SIGH]) cylinder(r1 = 0.45, r2 = 0.05, h = 0.8, $fn = 16);
        translate([-0.8, -0.8, 0]) cube([1.6, 1.6, 1.2]);                          // base
        for (k = [2 : 2 : SIGH - 4]) translate([-0.25, 0.3, k]) cube([0.5, 0.4, 0.08]);   // ladder rungs
        for (u = [-0.3, 0.22]) translate([u, 0.6, 1.2]) cube([0.08, 0.08, SIGH - 4]);
    }
    if (ERA == 1) for (s = [-1, 1]) {      // one blade for each direction, each to the engineer's right
        paint("trim") translate([SIGX + s * 0.4 - 0.05, s > 0 ? SIGY : SIGY - 4.6, SIGH - 2.8 - (s > 0 ? 0 : 3)]) cube([0.1, 4.6, 0.6]);
        paint("sign") translate([SIGX + s * 0.4 - 0.06, s > 0 ? SIGY + 3.8 : SIGY - 4.4, SIGH - 2.8 - (s > 0 ? 0 : 3)]) cube([0.12, 0.6, 0.6]);
    } else for (s = [-1, 1]) translate([SIGX + s * 0.35, SIGY, SIGH - 4.2]) {        // heads face +x and -x
        paint("iron") {
            translate([s < 0 ? -1.0 : 0, -0.7, 0]) cube([1.0, 1.4, 3.6]);                               // case
            translate([s < 0 ? -1.12 : 1.0, -1.35, -0.6]) cube([0.12, 2.7, 4.8]);                     // backboard
            for (k = [0 : 2]) translate([s < 0 ? -1.6 : 1.12, -0.45, 0.45 + k * 1.15]) cube([0.5, 0.9, 0.12]);   // hoods
        }
        for (k = [0 : 2]) paint("glass") translate([s < 0 ? -1.2 : 1.12, 0, 0.75 + k * 1.15])
            rotate([0, 90, 0]) cylinder(r = 0.36, h = 0.08, $fn = 16);
    }
}
// ---- 1950s-75 details: fuel-oil tank at the west end, platform bench by the waiting-room door
module details() if (ERA == 2) FT() {
    paint("iron") translate([-3.2, 15, 0]) {
        translate([0, 0, 2.5]) rotate([-90, 0, 0]) cylinder(r = 1.6, h = 6, $fn = 28);
        for (y = [0.8, 5.2]) translate([-1.2, y - 0.2, 0]) cube([2.4, 0.4, 1.4]);
    }
    paint("furniture") translate([6, W + 1.2, PL[3]]) {
        translate([0, 0, 1.4]) cube([6, 1.5, 0.15]);  translate([0, 0, 1.55]) cube([6, 0.15, 1.5]);
        for (u = [0.2, 5.6]) translate([u, 0, 0]) cube([0.2, 1.5, 1.4]);
    }
}

// ---- interior (ESTIMATE layout, see the header) ----------------------------------------------
PT = 0.4;                                // partition thickness
// [x, y0, y1, [door centres], ticket window centre (0 = none)]: partitions across the building
PXS = [[19, TW, W - TW, [4], 10], [30, TW, W - TW, [17], 0], [37, TW, W - TW, [13.5, 21.75], 0], [PASS, TW, W - TW, [4], 0]];
// [y, x0, x1, [door centres]]: partitions along the building
PYS = [[12, 30, 37, [33.5]], [15, 37, PASS, [40]], [19.5, 37, PASS, []]];
module door_casing(len) {                // drawn at u = 0 in the (u, z) plane, door 3 ft wide, 7 ft high
    for (u = [-1.8, 1.5]) translate([u, -0.05, FLOOR]) cube([0.3, PT + 0.1, 7.3]);
    translate([-1.8, -0.05, FLOOR + 7]) cube([3.6, PT + 0.1, 0.3]);
}
module partition_x(p) {
    x = p[0];
    paint("lining") difference() {
        translate([x - PT / 2, p[1], FLOOR]) cube([PT, p[2] - p[1], CEIL - FLOOR]);
        for (d = p[3]) translate([x - 1, d - 1.5, FLOOR - 0.1]) cube([2, 3, 7.1]);
        if (p[4]) translate([x - 1, p[4] - 1.2, FLOOR + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        for (d = p[3]) translate([x, d, 0]) rotate([0, 0, 90]) translate([0, -PT / 2, 0]) door_casing();
        translate([x - PT / 2 - 0.08, p[1], FLOOR]) cube([PT + 0.16, p[2] - p[1], 0.45]);      // baseboard
        if (p[4]) { translate([x - 1.2, p[4] - 1.5, FLOOR + 3.4]) cube([2.4, 3, 0.2]);          // ticket shelf
                    for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, p[4] + k - 0.04, FLOOR + 3.6]) cube([0.1, 0.08, 2.4]); }
    }
}
module partition_y(p) {
    y = p[0];
    paint("lining") difference() {
        translate([p[1], y - PT / 2, FLOOR]) cube([p[2] - p[1], PT, CEIL - FLOOR]);
        for (d = p[3]) translate([d - 1.5, y - 1, FLOOR - 0.1]) cube([3, 2, 7.1]);
    }
    paint("furniture") {
        for (d = p[3]) translate([d, y - PT / 2, 0]) door_casing();
        translate([p[1], y - PT / 2 - 0.08, FLOOR]) cube([p[2] - p[1], PT + 0.16, 0.45]);
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();
module wall_bench(x0, y0, len, a) paint("furniture") rotate_about(x0, y0, a) {   // back along +x from (x0, y0), seat toward +y
    translate([x0, y0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
    translate([x0, y0, FLOOR + 1.55]) cube([len, 0.15, 1.6]);
    for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, FLOOR]) cube([0.2, 1.6, 1.4]);
}
module stove(x, y, flue = true) paint("iron") {
    translate([x, y, FLOOR]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        if (flue) cylinder(r = 0.22, h = CEIL - FLOOR, $fn = 12); }
    translate([x - 1.6, y - 1.6, FLOOR]) cube([3.2, 3.2, 0.06]);                     // stove board
}
module chair(x, y, a = 0) paint("furniture") rotate_about(x, y, a) translate([x, y, FLOOR]) {
    cube([1.4, 1.4, 1.5]); translate([0, 1.25, 1.5]) cube([1.4, 0.15, 1.6]); }
module table(x, y, lx, ly, h = 2.5) paint("furniture") translate([x, y, FLOOR]) {
    translate([0, 0, h - 0.12]) cube([lx, ly, 0.12]);
    for (i = [0.1, lx - 0.3], j = [0.1, ly - 0.3]) translate([i, j, 0]) cube([0.2, 0.2, h - 0.12]);
}
module interior_fit() FT() {
    paint("floor") difference() {                                                    // floor, plank lines
        translate([TW + LT + 0.01, TW + LT + 0.01, 0.02]) cube([L - 2 * (TW + LT) - 0.02, W - 2 * (TW + LT) - 0.02, FLOOR - 0.02]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        translate([TW + 1.2, TW + 1.2, -1]) cube([L - 2 * TW - 2.4, W - 2 * TW - 2.4, FLOOR + 0.6]);   // hollow underneath
    }
    for (p = PXS) partition_x(p);
    for (p = PYS) partition_y(p);
    // waiting room 0-19: benches round the walls, a double bench, stove
    wall_bench(1, TW + LT, 4, 0);  wall_bench(9, TW + LT, 3.5, 0);  wall_bench(16, TW + LT, 2.5, 0);
    wall_bench(TW + LT, W - 1.5, 9, -90);  wall_bench(TW + LT, 9, 7, -90);
    wall_bench(15, W - TW - LT, 3.2, 180);
    paint("furniture") translate([4.5, 12.6, FLOOR]) { cube([7, 0.2, 3.1]); translate([0, -1.6, 1.4]) cube([7, 3.4, 0.15]);
        for (u = [0, 3.4, 6.8]) translate([u, -1.6, 0]) cube([0.2, 3.4, 1.4]); }
    stove(15.5, 13.5);
    // ticket office 19-30: telegraph table in the bay, agent's desk, ticket case, safe, stove at chimney 21
    paint("furniture") {
        translate([BAY[0] - 4, W - TW - 2.6, FLOOR + 2.5]) cube([8, 2.6, 0.15]);
        for (u = [BAY[0] - 3.9, BAY[0] + 3.7]) translate([u, W - TW - 2.5, FLOOR]) cube([0.2, 2.4, 2.5]);
        translate([25.6, TW + 0.1, FLOOR]) { cube([4.6, 2.6, 2.5]); translate([0, 0, 2.5]) cube([4.6, 2.6, 0.12]); }   // desk
        translate([19.2 + PT / 2, 12.2, FLOOR]) cube([2.2, 4, 3.4]);                                      // ticket case
        translate([19.2 + PT / 2, 12.4, FLOOR + 3.4]) cube([1.6, 3.6, 2.6]);
    }
    chair(27.2, 3.4);  chair(BAY[0] - 0.7, W - TW - 4.2, 180);
    paint("iron") translate([28.0, 9.2, FLOOR]) cube([2.2 - PT / 2, 2.4, 3.6]);                     // safe
    stove(22.5, 8.5);
    // bed room 30-37 x 0-12
    paint("furniture") { translate([30.4, TW + LT + 0.05, FLOOR]) cube([4.8, 6.6, 1.6]);                // bed
                         translate([30.4, TW + LT + 0.05, FLOOR]) cube([4.8, 0.3, 4.2]);                // headboard
                         translate([36.6 - PT / 2 - 1.8, 7.4, FLOOR]) cube([1.6, 3.4, 3.6]); }          // dresser
    paint("bedding") translate([30.6, TW + LT + 0.4, FLOOR + 1.6]) cube([4.4, 6.0, 0.35]);
    // sitting room 30-37 x 12-24: table, chairs, rocker, parlour heater
    table(31.5, 16.6, 3.2, 3.2);  chair(31.4, 15.0);  chair(34.8, 20.6, 180);  chair(34.0, 14.3, 0);
    stove(35.4, 13.6, false);
    paint("iron") translate([35.4, 13.6, FLOOR + 3.9]) rotate([0, 90, 0]) cylinder(r = 0.22, h = 1.4, $fn = 12);   // pipe to the flue
    // kitchen 37-43.5 x 0-15: range at the flue, table, sink, cupboard
    paint("iron") translate([37.3 + PT / 2, 10.2, FLOOR]) { cube([2.4, 3.6, 2.6]); translate([1.0, 1.4, 2.6]) cylinder(r = 0.25, h = CEIL - FLOOR - 2.6, $fn = 12); }
    table(39.5, 5.2, 3, 4);  chair(40.3, 3.5);  chair(40.3, 9.8, 180);
    paint("furniture") { translate([PASS - PT / 2 - 2, 9.4, FLOOR]) cube([2, 4.6, 2.8]);                 // sink bench
                         translate([37.2 + PT / 2, TW + LT, FLOOR]) cube([2.2, 1.6, 6.5]); }              // cupboard
    // pantry shelves 15-19.5, closet 19.5-24
    paint("furniture") for (z = [2.5, 4.5, 6.5]) translate([PASS - PT / 2 - 1.4, 15.3, FLOOR + z]) cube([1.4, 3.9, 0.12]);
    // freight room 43.5-75.5: platform scale, crates, barrels, two-wheel truck
    paint("furniture") {
        translate([PASS + 3, 9.5, FLOOR]) cube([6, 4.5, 0.12]);
        translate([PASS + 2.4, 11, FLOOR]) { cube([0.4, 0.4, 4.6]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[L - 4, 1, 2.5, 2, 2], [L - 4, 3.5, 2, 2, 1.6], [L - 6.6, 1, 2, 2.5, 2], [L - 4, 17, 3, 5.5, 2.4],
                  [L - 8, 19.5, 3, 3, 3], [PASS + 12, 1, 6, 3, 1.5], [PASS + 12, 1, 4, 3, 3]])
            translate([c[0], c[1], FLOOR]) cube([c[2], c[3], c[4]]);
        for (b = [[L - 3, 12.5], [L - 5.2, 12.8], [L - 3.2, 10.4], [PASS + 2.5, 20], [PASS + 4.7, 20.3]])
            translate([b[0], b[1], FLOOR]) cylinder(r = 1, h = 2.9, $fn = 20);
    }
    paint("iron") translate([PASS + 20, 12, FLOOR]) rotate([0, 0, 20]) {
        translate([0, 0, 0]) cube([0.15, 1.6, 4.4]); translate([0, 1.45, 0]) cube([0.15, 0.15, 4.4]);
        translate([-0.6, 0, 0.1]) cube([0.6, 1.6, 0.1]);
        for (j = [-0.1, 1.7]) translate([0.2, j, 0.6]) rotate([0, 90, 90]) cylinder(r = 0.6, h = 0.15, $fn = 16, center = true);
    }
}
module interior() { if (INTERIOR) interior_fit(); else FT() paint("floor")
    translate([TW + LT, TW + LT, 0.02]) cube([L - 2 * (TW + LT), W - 2 * (TW + LT), FLOOR - 0.02]); }

module assembled() {
    if (CUT == 2) intersection() { union() { body(); brackets(); interior(); } fbox(-30, -30, -1, L + 60, W + 60, FLOOR + 7.5); }
    else { body(); brackets(); interior(); }
    if (CUT == 0) roof_set();
    if (ERA < 3) platform();
    signal(); details();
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
WIN = TW + LT + 0.02;                    // a long wall's depth with its lining
module kit() {
    if (PART == "wall_track") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), ft(PLATE), -ft(W - WIN)]) rotate([90, 0, 0])
            intersection() { body(); fbox(-0.5, W - WIN, 0, L + 1, BAY[2] + 1.5, PLATE); }
    if (PART == "wall_town") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), 0, ft(WIN)]) rotate([-90, 0, 0])
            intersection() { body(); fbox(-0.5, -1, 0, L + 1, 1 + WIN, PLATE); }
    if (PART == "end_waiting") tiles(EH, W + 1)
        translate([0, ft(0.5), ft(WIN)]) rotate([0, 90, 0])
            intersection() { body(); union() { fbox(-0.6, WIN, 0, 0.6 + WIN, W - 2 * WIN, PLATE); fbox(-0.6, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "end_freight") tiles(EH, W + 1)
        translate([ft(EH), ft(0.5), -ft(L - WIN)]) rotate([0, -90, 0])
            intersection() { body(); union() { fbox(L - WIN, WIN, 0, 0.6 + WIN, W - 2 * WIN, PLATE); fbox(L - 0.5, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "floor") tiles(L - 2 * WIN, W - 2 * WIN) FT() paint("foundation") cube([L - 2 * WIN, W - 2 * WIN, 0.4]);
    if (PART == "interior") tiles(L - 2 * WIN, W - 2 * WIN) translate([-ft(TW + LT), -ft(TW + LT), 0]) interior_fit();
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "roof_ties") for (i = [0, 1]) translate([0, i * ft(R * W / 2 + 2), -ft(TIEX[i])])
        translate([0, -ft(PLATE), 0]) rotate([0, 0, 0]) rotate([-90, 0, 0]) rotate([0, 0, -90]) roof_tie(TIEX[i]);
    if (PART == "chimneys") for (i = [0 : len(CHIMS) - 1]) translate([i * ft(3), 0, ft(RIDGE + 3)])
        rotate([180, 0, 0]) translate([-ft(CHIMS[i]), -ft(W / 2), 0]) chimney(CHIMS[i]);
    if (PART == "brackets") {           // eave braces then the 4 gable braces, in sheets that fit BED
        n = len(BRK[0]) + len(BRK[1]);  cols = max(1, floor(BED / ft(4.8)));  rows = max(1, floor(BED / ft(5.6)));
        per = cols * rows;  sheets = ceil((n + 4) / per);
        echo(str("brackets: ", n, " eave + 4 gable braces on ", sheets, " sheet(s)"));
        for (i = [0 : n + 3]) let (k = floor(i / per), j = i % per)
            if (SECTION == 0 || SECTION == k + 1)
                translate([SECTION == 0 ? k * (ft(cols * 4.8) + 8) : 0, 0, 0]) FT() paint("trim")
                    translate([(j % cols) * 4.8 + 0.4, floor(j / cols) * 5.6, 0])
                        if (i < n) translate([0, -PLATE + 5.0]) linear_extrude(0.3) bracket2d();
                        else translate([0, -GZ + 4.0]) linear_extrude(0.3) gbracket2d();
    }
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
    if (PART == "signal") translate([0, 0, ft(1.4)]) rotate([-90, 0, 0]) rotate([0, 0, 0]) translate([-ft(SIGX), -ft(SIGY), 0]) signal();
    if (PART == "details") translate([ft(3.2), 0, 0]) details();
}

if (PART == "all") assembled(); else kit();
echo(str("Warden depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ",
         round(ft(PL[1])), " mm platform, ridge ", round(ft(RIDGE)), " mm high, ",
         len(BRK[0]) + len(BRK[1]), " eave brackets"));
