// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Monroe_Depot.scad
//  MILWAUKEE ROAD - MONROE, WASH. DEPOT (Everett branch, built 1911)
//  Long one-storey wood combination depot: waiting room, agent's office with an operator's
//  bay, second waiting room / express room, freight room. Built 1911 by M. L. Maltby for
//  $2,841.29 (Waymarking WM7ACR). Moved about 1947 (project note, source not seen) to 321 North Lewis St,
//  where it stands today at 47.8585 N, 121.9702 W. Rib Side Works, 23 Dec 2026.
//
//  NO DRAWING FOUND: MPL MilwRoad has only Monroe, Wis. and Monroe Center, Ill. items (searched
//  23 Dec 2026). Sizes come from the roof seen from above and from five 2009 photos on Waymarking.
//  KNOWN (seen in the 2009 photos or measured from above)
//   - gable roof over the whole building, about 29.2 x 9.7 m (USGS NAIP), 29.6 x 10.0 m (Esri 2025)
//     and 29.3 x 10.6 m (OpenStreetMap outline): the model roof is 96 x 32 ft (29.3 x 9.8 m).
//   - wide eaves on every side with a boarded soffit; knee braces about 8 ft 4 in apart along
//     the eaves and five under each rake.
//   - narrow lap siding above a belt at the window sills, wide lap siding below it; the narrow
//     siding runs up into the gables; no corner boards.
//   - track side, west to east: window pair, door, bay with three tall windows, door, window pair,
//     window pair, door, door, window pair.
//   - town side, west to east: X-braced freight door, bay with two small window pairs, door, two high
//     square windows, large braced freight door with a boarded panel over it.
//   - two windows in each end wall. "321", HAIR DEPOT banners, dark red paint with white trim,
//     green standing-seam metal roof and green fascia (2009).
//   - the sign in front (a modern painting) shows the 1911 depot with the track along the side that has
//     the three-window bay, a MONROE board on the end gable, a brick chimney at the ridge, orange walls
//     over a dark brown wainscot, white windows. ERA 1 follows that painting.
//  ESTIMATE (check against a tape measure or a drawing)
//   - body 88 x 24 ft (roof less 4 ft overhangs), floor 1 ft 5 in above grade, plate 12 ft above the
//     floor, roof pitch 6 in 12 (+- 1), every opening place and size (projected from the photos, +- 1 ft),
//     both bays 14 ft 6 in x 3 ft (depth is hidden under the eave), whether the town-side bay is original.
//   - ERA 1: 6-over-6 sash (seen today only in the town bay), one track-side freight door where two later
//     doors are now, chimney place, track platform, all colours.
//   - the whole interior.
//
//  x along the track, x = 0 WEST (waiting room) end, x = L EAST (freight) end; y = 0 town side (south),
//  track side +y (north), feet. (Duvall has its freight end at x = 0; this one is the other way round.)
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = as built, 1911-1930s (orange / dark brown / white, from the sign painting; GRAY = 1 gives the
//          Milwaukee standard light gray / dark gray, ESTIMATE),
//  ERA 2 = the salon as photographed in 2009 (dark red, white trim, green metal roof, timber deck).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_waiting", "end_freight", "bay_track", "bay_town", "floor",
//    "roof" (print 2), "chimney", "platform" (ERA 2: the deck), "stoop" (town-side door steps),
//    "interior" (floor, partitions and furniture; use it instead of "floor").
//    wall_town, bay_town, floor and interior are the same in both eras.
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roof and chimney off, 2 = also cut every wall at 7.5 ft above the floor.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 250;      // usable print bed, mm (256 mm bed)
ERA     = 1;
GRAY    = 0;        // ERA 1 only: 1 = Milwaukee standard gray
INTERIOR = 1;
CUT     = 0;
// new paints are set before the include
G1 = GRAY == 1;
COL_WAIN   = ERA == 2 ? "#682223" : G1 ? "#55585A" : "#4A3026";   // wide siding below the belt, belt
COL_FASC   = ERA == 2 ? "#1F5F5B" : G1 ? "#55585A" : "#4A3026";
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
COL_LINING = "#D8CCA6";  COL_FLOOR = "#9C7A52";  COL_FURN = "#6B4A2E";  COL_IRON = "#2B2B2B";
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
//   rooms  : [x0, len, kind]  rooms along the main block, x0 relative to the block start (Tom 13 Dec 2026:
//            every building gets an interior). kind 0 general waiting room, 1 agent / ticket office,
//            2 baggage and express, 3 freight room, 4 women's waiting room, 5 living quarters, 6 empty / store.
//            [] = a best-guess layout from the block length (ESTIMATE): waiting room at x = 0 (the
//            passenger end), agent's office next, baggage / freight room at the far end.
//  Switches: DEPOT_INTERIOR = true hollows the walls (cut window and door openings), lays a floor and draws
//            partitions, benches, ticket counter, stove and freight-room fittings.  DEPOT_ROOF = false
//            leaves off roofs and ceilings so the rooms can be seen from above (viewer 'inside' models).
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
COL_GLASS = "#BFD6E0";   // light clear glass (Tom 18 Dec 2026; was #3F5866 dark blue)
COL_DOOR  = "#4A2E1C";
COL_FOUND = "#A8A398";
COL_PLAT  = "#8E8A84";
COL_SASH  = COL_TRIM;    // window sash and frames (set per depot when photos show a different colour)
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
GLASS_ALPHA = 0.15;      // see-through glass in OpenSCAD (Tom 18 Dec 2026); the GLB glass is see-through too (make_glb P_LOOK)
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }

function ft(v) = v * 304.8 / SCALE;
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

FLOOR = 1.5;    // floor above grade (ft) unless a station sets it
DEPOT_INTERIOR = true;   // hollow walls + rooms and furniture (Tom 13 Dec 2026); a station that draws its own interior sets false
DEPOT_ROOF = true;       // false = no roofs or ceilings, to look into the rooms
DEPOT_BRACKETS = true;   // false = no eave brackets from the builder; the station draws its own (Mayville, 22 Dec 2026)
GABLE_OUT = 1;           // how far a gable roof runs past the end walls, ft; a station sets its own from its drawing (22 Dec 2026)
WALL = 0.75;        // wall thickness (ft) when DEPOT_INTERIOR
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
        if (kind == 3) {      // bell-cast hip: a flatter skirt over the eaves, then the steep roof (one closed shape since 22 Dec 2026)
            L = l + 2 * ov; W = w + 2 * ov; run = min(L, W) / 2; X = x0 - ov; Y = y0 - ov;
            ridge = eave + ov * rise * 0.45 + rise * 1.25 * run;              // same eave and ridge heights as before
            q = min(ov + 1, run * 0.6); zq = eave + 0.78 * (ridge - eave) * q / run;   // where the flare ends
            hull() { fbox(X, Y, eave, L, W, 0.4); fbox(X + q, Y + q, zq, L - 2 * q, W - 2 * q, 0.6); }
            hull() { fbox(X + q, Y + q, zq, L - 2 * q, W - 2 * q, 0.6);
                     fbox(X + run - 0.05, Y + run - 0.05, ridge, max(L - 2 * run, 0.1), max(W - 2 * run, 0.1), 0.6); }
        } else if (kind == 1) roof_solid(x0 - GABLE_OUT, l + 2 * GABLE_OUT, y0 - ov, w + 2 * ov, eave, rise, 1);
        else if (kind == 2) roof_solid(x0 - ov, l + 2 * ov, y0 - 1, w + 2, eave, rise, 2);
        else roof_solid(x0 - ov, l + 2 * ov, y0 - ov, w + 2 * ov, eave, rise, kind);
    }
    // boxed eave (fascia and soffit) along the eave sides only; on a gable roof the gable ends
    // stay open to the rake (27 Nov 2026 - it used to run round the gable ends as a shelf)
    if (kind == 1) paint("trim") for (s = [0, 1]) fbox(x0 - GABLE_OUT, s ? y0 + w - 0.3 : y0 - ov, eave - 0.6, l + 2 * GABLE_OUT, ov + 0.3, 0.6);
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
module block(b, open = []) {        // open = [[x, side, half width, top], ...] places behind a bay, where the belt is cut away
    x0 = b[0]; l = b[1]; y0 = b[2]; w = b[3]; plate = b[4]; rise = b[5]; kind = b[6]; ov = b[7]; sid = b[8];
    if (!DEPOT_INTERIOR) wall_paint(sid) fbox(x0, y0, 0.5, l, w, plate - 0.5);
    if (sid == 0) paint("trim") {                                   // belt course, water table, corner boards
        // rings round the walls (16 Dec 2026: were solid slabs, which floored over every interior)
        for (z = [[FLOOR + WAIN - 0.2, 0.35], [0.5, 0.4]]) difference() {
            fbox(x0 - 0.15, y0 - 0.15, z[0], l + 0.3, w + 0.3, z[1]);
            fbox(x0 + 0.1, y0 + 0.1, z[0] - 0.1, l - 0.2, w - 0.2, z[1] + 0.2);
            for (o = open) if (z[0] > FLOOR) fbox(o[0] - o[2], o[1] == 1 ? y0 + w - 0.5 : y0 - 0.5, FLOOR, 2 * o[2], 1, o[3] - FLOOR); }
        for (x = [x0 - 0.25, x0 + l - 0.15], y = [y0 - 0.25, y0 + w - 0.15]) fbox(x, y, 0.5, 0.4, 0.4, plate - 0.5);
    }
    // brackets under wide eaves, hung from the underside of the boxed eave (soffit). Until 27 Nov 2026
    // they were drawn up to the wall plate, which on a steep roof came up through the shingles (Sparta).
    if (DEPOT_BRACKETS && sid == 0 && ov >= 2 && kind != 5) paint("trim") {
        soffit = plate - (kind == 4 ? 0 : ov * rise) - 0.6;
        d = ov * 0.8;  h = 1.6;                                      // reach and drop
        if (kind != 2) for (x = [x0 + 2 : 6 : x0 + l - 1], s = [0, 1])          // eaves along the track
            translate([ft(x), s ? ft(y0 + w) : ft(y0), ft(soffit - h)]) rotate([0, 0, s ? 0 : 180]) bracket(d, h);
        if (kind != 1) for (y = [y0 + 2 : 6 : y0 + w - 1], s = [0, 1])          // eaves on the ends (hip, cross gable, flat)
            translate([s ? ft(x0 + l) : ft(x0), ft(y), ft(soffit - h)]) rotate([0, 0, s ? -90 : 90]) bracket(d, h);
    }
    paint("foundation") fbox(x0, y0, 0, l, w, 0.5);
    if (DEPOT_ROOF) { roof(x0, l, y0, w, plate, rise, kind, ov);
                     gable_ends(x0, l, y0, w, plate, rise, kind, sid); }
}
module pavilion(p) {
    x0 = p[0]; l = p[1]; y0 = p[2]; w = p[3]; plate = p[4]; nx = p[8]; ny = p[9];
    paint("trim") for (i = [0 : nx - 1], j = [0 : ny - 1])
        fbox(x0 + 0.3 + i * (l - 1.6) / max(nx - 1, 1), y0 + 0.3 + j * (w - 1.6) / max(ny - 1, 1), 0, 1, 1, plate);
    paint("trim") { fbox(x0, y0, plate - 1, l, 0.8, 1); fbox(x0, y0 + w - 0.8, plate - 1, l, 0.8, 1); }
    if (DEPOT_ROOF) roof(x0, l, y0, w, plate, p[5], p[6], p[7]);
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
// The bay stops under the boxed eave (Tom 22 Dec 2026). Before that its walls ran up to the wall plate, which on
// a sloping eave came out through the shingles. A bay deeper than the eave gets a thin roof over the part that
// shows. Gable-end (roof 2), flat (4) and own-roof (5) blocks have no eave over the bay and are as before.
// BAY_UNDER_EAVE = false in a station file gives the old full-height bay.
BAY_UNDER_EAVE = true;
function bay_top(B, plate) = BAY_UNDER_EAVE && (B[6] == 0 || B[6] == 1 || B[6] == 3)
    ? min(plate - 0.3, B[4] - B[7] * B[5] - 0.55) : plate - 0.3;
// Real windows in the bay (Tom 22 Dec 2026): framed sash in the front and in both slanted sides, a second row on a
// two-storey bay, and - with DEPOT_INTERIOR - a hollow bay open to the office. Before, it was a solid block with one
// flat pane. Number and size of the windows are worked out from the bay's width and depth: an ESTIMATE unless a plan
// says otherwise. BAY_WINDOWS = false in a station file gives the old bay.
BAY_WINDOWS = true;
// a station that draws its own bay sets BAY_TOP (the 22 Dec ones); the shared builder then leaves the wall behind it alone.
// Do not give BAY_TOP a value here: it would be worked out before the station's own sizes are known.
function bay_opens() = BAY_WINDOWS && DEPOT_INTERIOR && is_undef(BAY_TOP);
BAY_T = 0.45;       // bay wall thickness, ft
function bay_low(top)  = FLOOR + max(1, min(2.8, top - 0.6 - FLOOR - 4.5));          // sill; lower under a low eave
function bay_rows(top) = let (z = bay_low(top)) top - FLOOR >= 15.5
    ? [[z, 5.5], [top - 5.4, 4.5]] : [[z, min(5.5, top - 0.9 - z)]];                  // [sill, height]
// is an opening hidden behind a bay? (it is then left out: the wall is open there)
function in_bay(o, sill, bays, blocks, main) = bay_opens() && len([for (b = bays) let (K = b[4] == undef ? main : b[4])
    if (b[1] == o[1] && K == (o[5] == undef ? main : o[5]) && abs(b[0] - o[0]) < b[2] / 2 - 0.4 && sill < bay_top(blocks[K], blocks[K][4]) - 0.5) 1]) > 0;
// the windows of a bay: [centre x, y, turn, width]
function bay_list(w, d) = let (f = w - 1.4 * d, ls = d * 1.2207,
    n = f >= 8.6 ? 3 : f >= 5.3 ? 2 : 1,                                             // windows across the front
    fw = n == 1 ? min(f - 1.3, 3.2) : (f - 1.3 - 0.8 * (n - 1)) / n,
    sw = min(2.2, ls - 1.6))                                                         // one in each slanted side
    concat([for (i = [0 : n - 1]) if (fw >= 0.8) [(i - (n - 1) / 2) * (fw + 0.8), d, 180, fw]],
           sw >= 0.8 ? [for (k = [-1, 1]) [k * (w / 2 - 0.35 * d), d / 2, 180 - k * atan(1 / 0.7), sw]] : []);
// window openings only, for a station that hollows the bay itself (Sparta): stops at the wall face, so frames stay
module bay_holes(B, x, side, w, d, plate) let (top = bay_top(B, plate)) translate([ft(x), ft(side == 1 ? B[2] + B[3] : B[2]), 0]) mirror([0, side == 1 ? 0 : 1, 0])
    for (r = bay_rows(top), o = bay_list(w, d)) if (r[1] > 1) translate([ft(o[0]), ft(o[1]), ft(r[0])]) rotate([90, 0, o[2]])
        translate([-ft(o[3] / 2), 0, -ft(BAY_T + 0.3)]) cube([ft(o[3]), ft(r[1]), ft(BAY_T + 0.3) + 0.005]);
module bay(B, x, side, w, d, plate, sid) { if (BAY_WINDOWS) bay_glazed(B, x, side, w, d, plate, sid); else bay_plain(B, x, side, w, d, plate, sid); }
module bay_glazed(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];
    top = bay_top(B, plate);  f = w - 1.4 * d;
    W = bay_list(w, d);
    P = [[-w / 2, 0], [w / 2, 0], [f / 2, d], [-f / 2, d]];
    module shape(grow = 0) offset(delta = ft(grow)) polygon([for (p = P) [ft(p[0]), ft(p[1])]]);
    module room() offset(delta = -ft(BAY_T)) polygon([for (p = [[-w / 2, -2], [w / 2, -2], P[1], P[2], P[3], P[0]]) [ft(p[0]), ft(p[1])]]);
    module at(o, z) translate([ft(o[0]), ft(o[1]), ft(z)]) rotate([90, 0, o[2]]) children();
    module front() intersection() { children(); translate([-ft(w), 0, 0]) cube([ft(2 * w), ft(2 * d), ft(top + 5)]); }   // nothing behind the wall line
    translate([ft(x), ft(yb), 0]) mirror([0, side == 1 ? 0 : 1, 0]) {
        wall_paint(sid) difference() {
            translate([0, 0, ft(0.5)]) linear_extrude(ft(top - 0.5)) shape();
            if (DEPOT_INTERIOR) {
                translate([0, 0, ft(FLOOR)]) linear_extrude(ft(top - FLOOR + (DEPOT_ROOF ? -0.3 : 1))) room();
                for (r = bay_rows(top), o = W) if (r[1] > 1) at(o, r[0]) translate([-ft(o[3] / 2), 0, -ft(BAY_T + 0.3)]) cube([ft(o[3]), ft(r[1]), ft(BAY_T + 0.5)]);
            }
        }
        if (DEPOT_INTERIOR) paint("doors") translate([0, 0, ft(FLOOR - 0.05)]) linear_extrude(ft(0.07)) intersection() { room(); translate([-ft(w), -ft(WALL)]) square([ft(2 * w), ft(d + WALL)]); }
        for (r = bay_rows(top), o = W) if (r[1] > 1) at(o, 0) translate([0, 0, 0.01]) window(o[3], r[1], r[0]);
        if (sid == 0) paint("trim") front() {                                         // water table, belt, corner boards
            for (z = [[0.5, 0.4], [bay_low(top) - 0.75, 0.35]]) translate([0, 0, ft(z[0])]) linear_extrude(ft(z[1])) difference() { shape(0.12); shape(-0.1); }
            for (k = [-1, 1]) translate([ft(k * f / 2), ft(d), ft(0.5)]) linear_extrude(ft(top - 0.5)) circle(r = ft(0.22), $fn = 8);
        }
        if (top < plate - 0.3 && d > B[7]) paint("roof") translate([0, 0, ft(top - 0.02)]) linear_extrude(ft(0.3))
            polygon([for (p = [[-w / 2, 0], [w / 2, 0], [f / 2 + 0.3, d + 0.4], [-f / 2 - 0.3, d + 0.4]]) [ft(p[0]), ft(p[1])]]);
    }
}
module bay_plain(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];
    s = side == 1 ? 1 : -1;
    top = bay_top(B, plate);  f = w - 1.4 * d;  z0 = FLOOR + max(1, min(2.8, top - 0.6 - FLOOR - 4.5));  gh = min(5.5, top - 0.6 - z0);   // low eave: lower sill
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.7, s * d], [-w / 2 + d * 0.7, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(top - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    if (gh > 0.5) paint("glass") translate([ft(x), ft(yb + s * d) + s * 0.02, 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f) / 2 + ft(0.3), ft(z0), 0]) cube([ft(f - 0.6), ft(gh), ft(0.08)]);
    if (top < plate - 0.3 && d > B[7]) paint("roof") translate([ft(x), ft(yb), ft(top - 0.02)]) linear_extrude(ft(0.3))
        polygon([for (p = [[-w / 2, 0], [w / 2, 0], [f / 2 + 0.3, s * (d + 0.4)], [-f / 2 - 0.3, s * (d + 0.4)]]) [ft(p[0]), ft(p[1])]]);
}

// ---- the whole depot -------------------------------------------------------
module depot(blocks, pavs = [], wins = [], doors = [], bays = [], chims = [], plat = 0, main = 0, rooms = []) {
    B = blocks[main];
    for (i = [0 : len(blocks) - 1]) block(blocks[i], !bay_opens() ? [] : [for (o = bays) if ((o[4] == undef ? main : o[4]) == i && o[1] < 2)
        [o[0], o[1], o[2] / 2 - 0.6, bay_top(blocks[i], blocks[i][4])]]);
    if (DEPOT_INTERIOR) {
        difference() {                                              // hollow walls of all blocks together
            for (b = blocks) wall_paint(b[8]) fbox(b[0], b[2], 0.5, b[1], b[3], b[4] - 0.5);
            for (b = blocks) fbox(b[0] + WALL, b[2] + WALL, FLOOR, b[1] - 2 * WALL, b[3] - 2 * WALL,
                                  b[4] - FLOOR - (DEPOT_ROOF ? 0.4 : -0.2));
            for (o = wins)  if (!in_bay(o, o[4], bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1])
                translate([-ft(o[2]) / 2, ft(o[4]), -ft(WALL + 0.5)]) cube([ft(o[2]), ft(o[3]), ft(WALL + 0.6)]);
            for (o = doors) if (!in_bay(o, FLOOR, bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1])
                translate([-ft(o[2]) / 2, ft(FLOOR), -ft(WALL + 0.5)]) cube([ft(o[2]), ft(o[3]), ft(WALL + 0.6)]);
            if (bay_opens()) for (o = bays) let (K = blocks[o[4] == undef ? main : o[4]]) on_face(K, o[0], o[1])                 // the office is open to its bay
                translate([-ft(o[2] / 2 - 0.6), ft(FLOOR), -ft(WALL + 0.5)]) cube([ft(o[2] - 1.2), ft(bay_top(K, K[4]) - 0.8 - FLOOR), ft(WALL + 0.6)]);
        }
        for (b = blocks) paint("doors") fbox(b[0] + WALL, b[2] + WALL, FLOOR - 0.05, b[1] - 2 * WALL, b[3] - 2 * WALL, 0.06);   // top 0.01 ft above the wall cut (17 Dec: coplanar faces rendered black)
        interior(blocks[main], rooms);
    }
    for (p = pavs) pavilion(p);
    for (o = wins)  if (!in_bay(o, o[4], bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = doors) if (!in_bay(o, FLOOR, bays, blocks, main)) on_face(blocks[o[5] == undef ? main : o[5]], o[0], o[1]) door(o[2], o[3], o[4]);
    for (o = bays)  let (K = blocks[o[4] == undef ? main : o[4]]) bay(K, o[0], o[1], o[2], o[3], K[4], K[8]);
    for (c = chims) paint("chimney") { fbox(c[0] - 0.8, c[1] - 0.8, 4, 1.6, 1.6, c[2] - 4); fbox(c[0] - 1, c[1] - 1, c[2] - 0.5, 2, 2, 0.5); }
    if (plat != 0) paint("platform") fbox(plat[0], B[2] + B[3], 0, plat[1], plat[2], plat[3]);
}

// ---- interiors (Tom 13 Dec 2026) ---------------------------------------------------------
// Best-guess fittings of a Milwaukee Road country depot: plaster partitions, wood floor, benches,
// coal stove, agent's desk with telegraph table, ticket counter, safe, baggage cart, freight scale,
// crates.  Colours use the existing paints (stucco = plaster, doors = wood, trim = iron) so the
// coloured GLB export needs no change.  Every interior is an ESTIMATE unless a plan says otherwise.
function default_rooms(l) = l <= 30 ? [[0, l * 0.62, 0], [l * 0.62, l * 0.38, 1]]
                          : l <= 50 ? [[0, l * 0.45, 0], [l * 0.45, l * 0.25, 1], [l * 0.70, l * 0.30, 3]]
                          :           [[0, l * 0.40, 0], [l * 0.40, l * 0.18, 1], [l * 0.58, l * 0.14, 2], [l * 0.72, l * 0.28, 3]];
module interior(B, rooms = []) {
    x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3]; plate = B[4];
    R = len(rooms) > 0 ? rooms : default_rooms(l);
    yi = y0 + WALL; wi = w - 2 * WALL; hi = plate - FLOOR - 0.4;
    for (i = [0 : len(R) - 1]) {
        r = R[i]; rx = x0 + r[0]; rl = r[1];
        if (i > 0) paint("stucco") {                                     // partition with a doorway in the middle
            fbox(rx - 0.2, yi, FLOOR, 0.4, wi / 2 - 1.75, hi);
            fbox(rx - 0.2, yi + wi / 2 + 1.75, FLOOR, 0.4, wi / 2 - 1.75, hi);
            fbox(rx - 0.2, yi + wi / 2 - 1.75, FLOOR + 7.5, 0.4, 3.5, max(hi - 7.5, 0.1));
        }
        room(r[2], rx + (i > 0 ? 0.2 : WALL), rl - (i > 0 ? 0.2 : WALL) - (i == len(R) - 1 ? WALL : 0.2), yi, wi, i == 0, i == len(R) - 1);
        if (i < len(R) - 1 && (r[2] == 0 || r[2] == 4) && R[i + 1][2] == 1)    // ticket window shelf into the office
            paint("doors") fbox(rx + rl - 0.9, yi + wi / 2 - 4, FLOOR + 3.4, 0.9, 2.2, 0.15);
    }
}
module bench(x, y, l, back = 1) {                                      // along x, seat 1.5 ft deep
    paint("doors") { fbox(x, y, FLOOR, l, 1.5, 1.4); fbox(x, back ? y + 1.3 : y, FLOOR, l, 0.2, 3); }
}
module room(kind, x, l, y, w, first, last) {
    if (kind == 0 || kind == 4) {                                       // waiting rooms
        bench(x + 1, y, min(l - 2, 14), 0);                             // along the town wall, back to the wall
        bench(x + 1, y + w - 1.5, min(l - 2, 14), 1);                   // along the track wall
        if (l > 16 && w > 14) { bench(x + 4, y + w / 2 - 1.5, l - 8, 0); bench(x + 4, y + w / 2, l - 8, 1); }
        paint("trim") { fbox(x + l / 2 - 1, y + w / 2 + (l > 16 ? 3.5 : -1), FLOOR, 2, 2, 3.2);   // coal stove
                        fbox(x + l / 2 - 0.3, y + w / 2 + (l > 16 ? 4.2 : -0.3), FLOOR + 3.2, 0.6, 0.6, 5); }
    }
    if (kind == 1) paint("doors") {                                     // agent / ticket office
        fbox(x + l / 2 - 2.5, y + w - 2.6, FLOOR, 5, 2.4, 2.6);          // agent's desk at the track-side bay
        fbox(x + l / 2 - 1.5, y + w - 5, FLOOR, 1.5, 1.5, 1.6);          // chair
        fbox(x + 0.2, y + w / 2 - 4, FLOOR, 2.2, 6, 3.4);                // ticket counter at the waiting room
        fbox(x + l - 3, y + 0.2, FLOOR, 2.5, 1.2, 6.5);                  // ticket case / pigeonholes
        paint("trim") fbox(x + l - 3, y + w / 2, FLOOR, 2.2, 2.2, 3.2);  // safe
    }
    if (kind == 2 || kind == 3) {                                       // baggage / freight
        paint("trim") fbox(x + 1.5, y + w / 2 - 2.5, FLOOR, 4, 5, 0.3);  // platform scale
        paint("trim") fbox(x + 1.5, y + w / 2 - 2.5, FLOOR, 0.4, 0.4, 4.5);
        paint("doors") for (i = [0 : max(0, floor((l - 8) / 4))]) fbox(x + 7 + i * 4, y + 0.6 + (i % 2) * 1.5, FLOOR, 3, 2.5, 2 + (i % 3) * 0.8);
        if (kind == 2) paint("doors") { fbox(x + l / 2 - 1.5, y + w - 4.5, FLOOR + 1, 7, 3, 0.4);    // baggage cart
                                        fbox(x + l / 2 - 1.5, y + w - 4.5, FLOOR, 0.4, 3, 1); }
    }
    if (kind == 5) paint("doors") {                                     // agent's living quarters
        fbox(x + 2, y + 2, FLOOR, 4, 3, 2.5); fbox(x + l - 7, y + w - 5, FLOOR, 6.5, 4.5, 2);
    }
}
// ---- end rsw_depot.scad ----


COL_BODY   = ERA == 2 ? "#682223" : G1 ? "#BDBDB6" : "#C9682F";   // narrow siding
COL_TRIM   = ERA == 2 ? "#E8E2D2" : G1 ? "#55585A" : "#E9E2CC";   // casings, knee braces, door frames
COL_SASH   = COL_TRIM;
COL_ROOF   = ERA == 2 ? "#2F5F57" : "#4B4946";
COL_DOOR   = ERA == 2 ? "#E8E2D2" : G1 ? "#55585A" : "#4A3026";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["trim", COL_TRIM], ["fascia", COL_FASC], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON]];

L = 88;  W = 24;  TW = 0.5;            // outside length, width, wall thickness
FLOOR = 1.4;                           // floor above grade
WAINT = 4.15;                          // top of the belt = window sills, above grade
PLATE = FLOOR + 12;                    // wall plate
R = 6 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 4;  RAKE = 4;                     // eave and rake overhang
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
BAYX = [15.5, 30];  BAYD = 3;          // both bays: track side and town side
CHIM = ERA == 2 ? [50, 15] : [31.5, 12];
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)
MUN = max(0.1, 0.3 * SCALE / 304.8);         // window muntin, ft (at least 0.3 mm)

// ---- openings: [x, side, w, h, sill, pair, sash]  side 0 town, 1 track, 2 west end (x = y), 3 east end
// sash: 0 = 6 over 6 in ERA 1, 1 over 1 in ERA 2; 1 = always 6 over 6; 2 = one nine-light sash
SW = 2.7;  SH = 5.0;
WINS = [
    [50.8, 0, 3.0, 3.0, 7.7, 0, 2], [59.3, 0, 3.0, 3.0, 7.7, 0, 2],                       // town, high windows
    [4.2, 1, SW, SH, WAINT, 1, 0], [50.7, 1, SW, SH, WAINT, 1, 0], [59.2, 1, SW, SH, WAINT, 1, 0],
    [83.0, 1, SW, SH, WAINT, 1, 0],                                                       // track, pairs
    [7.4, 2, SW, SH, WAINT, 0, 0], [16.6, 2, SW, SH, WAINT, 0, 0],                       // west end
    [7.4, 3, SW, SH, WAINT, 0, 0], [16.6, 3, SW, SH, WAINT, 0, 0]];                      // east end
// doors: [x, side, w, h, type]  4 glazed passenger, 5 plain, 6 freight door, straight and slant braces, 7 freight, X brace
DOORS = concat(
    [[10.3, 0, 5.4, 7.0, 7], [42.3, 0, 2.9, 7.0, 5], [67.8, 0, 6.4, 7.4, 6],              // town
     [12.5, 1, 2.9, 7.0, 4], [43.0, 1, 2.9, 7.0, 4]],                                     // track
    ERA == 2 ? [[68.1, 1, 2.9, 7.0, 5], [76.2, 1, 2.9, 7.0, 5]] : [[68.0, 1, 6.4, 7.4, 6]]);

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()

// ---- windows and doors, drawn in the x-z plane, z outward (as rsw_depot) -------------------------
// nx lights wide, rows = heights of the horizontal muntins (0-1), meet = draw a meeting rail
module sash_win(w, h, sill, nx, rows, meet) translate([-ft(w) / 2, ft(sill), 0]) {
    paint("glass") cube([ft(w), ft(h), ft(0.06)]);
    paint("sash") {
        translate([-ft(0.4), -ft(0.35), 0]) cube([ft(w + 0.8), ft(0.35), ft(0.4)]);          // sill
        translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.45), ft(0.3)]);              // head
        for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h), ft(0.25)]); // casing
        if (meet) translate([0, ft(h) / 2 - ft(0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]);
        if (nx > 1) for (k = [1 : nx - 1]) translate([ft(w * k / nx - MUN / 2), 0, 0]) cube([ft(MUN), ft(h), ft(0.12)]);
        for (r = rows) translate([0, ft(h * r - MUN / 2), 0]) cube([ft(w), ft(MUN), ft(0.12)]);
    }
}
module win_one(w, h, sill, sash) {
    if (sash == 2) sash_win(w, h, sill, 3, [1 / 3, 2 / 3], false);
    else if (sash == 1 || ERA == 1) sash_win(w, h, sill, 3, [0.25, 0.75], true);
    else sash_win(w, h, sill, 1, [], true);
}
module win_any(w, h, sill, pair, sash) {
    if (pair) for (s = [-1, 1]) translate([s * ft(w / 2 + 0.35), 0, 0]) win_one(w, h, sill, sash);
    else win_one(w, h, sill, sash);
}
module strip2(x0, z0, x1, z1, wd, th) linear_extrude(ft(th)) bar([ft(x0), ft(z0)], [ft(x1), ft(z1)], ft(wd));
module person_door(w, h, glazed) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") cube([ft(w), ft(h), ft(0.12)]);
    paint("trim") {
        for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + 0.4), ft(0.28)]);
        translate([-ft(0.35), ft(h), 0]) cube([ft(w + 0.7), ft(0.4), ft(0.32)]);
    }
    if (glazed) {
        paint("glass") translate([ft(0.45), ft(3.4), 0]) cube([ft(w - 0.9), ft(3.0), ft(0.16)]);
        paint("sash") { for (k = [1, 2]) translate([ft(0.45 + (w - 0.9) * k / 3 - MUN / 2), ft(3.4), 0]) cube([ft(MUN), ft(3), ft(0.22)]);
                        for (k = [1, 2]) translate([ft(0.45), ft(3.4 + k - MUN / 2), 0]) cube([ft(w - 0.9), ft(MUN), ft(0.22)]); }
    }
}
module freight_door(w, h, x_brace) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("wainscot") difference() {
        cube([ft(w), ft(h), ft(0.15)]);
        for (u = [0.5 : 0.5 : w - 0.2]) translate([ft(u) - ft(0.03), -1, ft(0.15) - ft(min(GROOVE, 0.1))]) cube([ft(0.06), ft(h) + 2, 1]);
    }
    paint("trim") intersection() {
        cube([ft(w), ft(h), ft(0.32)]);
        union() {
            for (x = [0, w - 0.55]) translate([ft(x), 0, 0]) cube([ft(0.55), ft(h), ft(0.3)]);
            for (v = [0, h - 0.7]) translate([0, ft(v), 0]) cube([ft(w), ft(0.7), ft(0.3)]);
            if (x_brace) { strip2(0.3, 0.3, w - 0.3, h - 0.3, 0.4, 0.27); strip2(w - 0.3, 0.3, 0.3, h - 0.3, 0.4, 0.27); }
            else { strip2(w / 2, 0.3, w / 2, h - 0.3, 0.45, 0.27);
                   for (s = [-1, 1]) strip2(w / 2 + s * 0.3, h - 0.6, w / 2 + s * (w / 2 - 0.9), 0.4, 0.45, 0.27); }
        }
    }
    if (!x_brace) paint("wainscot") {                                       // boarded panel over the big door
        translate([0, ft(h + 0.1), 0]) cube([ft(w), ft(2.0), ft(0.06)]);
        for (v = [h + 0.1, h + 1.9]) translate([0, ft(v), 0]) cube([ft(w), ft(0.2), ft(0.15)]);
    }
}
module any_door(w, h, type) {
    if (type == 4) person_door(w, h, true);
    if (type == 5) person_door(w, h, false);
    if (type == 6) freight_door(w, h, false);
    if (type == 7) freight_door(w, h, true);
}

// ---- wall slabs, wall frame: u along the wall, v up, outside face at w = 0, inside +w ---------
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) difference() {
    linear_extrude(TW) wall_shape(len, gable);
    for (v = [0.5 + 0.6 : 0.6 : WAINT - 0.4]) translate([-1, v, -0.01]) cube([len + 2, 0.06, GROOVE]);              // wide siding
    for (v = [WAINT + 0.36 : 0.36 : PLATE + (gable ? R * len / 2 : 0) - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);
}
function rake_v(len, u) = PLATE + R * min(u, len - u);      // underside of the roof over the wall at u
// knee brace: post on the wall with a shaped foot, slanted strut, top arm under the roof
module knee(u, vtop, reach, slope = 0) {
    translate([u - 0.17, vtop - 3.6, -0.3]) cube([0.34, 3.55, 0.3]);
    hull() { translate([u - 0.17, vtop - 3.6, -0.42]) cube([0.34, 0.25, 0.42]); translate([u - 0.17, vtop - 3.05, -0.3]) cube([0.34, 0.1, 0.3]); }
    hull() { translate([u - 0.15, vtop - 2.7, -0.45]) cube([0.3, 0.35, 0.2]);
             translate([u - 0.15, vtop - slope * (reach - 0.4) - 0.5, -reach + 0.3]) cube([0.3, 0.3, 0.25]); }
    hull() { translate([u - 0.15, vtop - 0.4, -0.3]) cube([0.3, 0.35, 0.3]);
             translate([u - 0.15, vtop - slope * reach - 0.4, -reach]) cube([0.3, 0.35, 0.3]); }
}
module wall_painted(len, gable, braces = []) {
    paint("wainscot") {
        render() intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, WAINT - 0.3, 3]); }
        translate([-0.08, WAINT - 0.32, -0.2]) cube([len + 0.16, 0.32, 0.21]);     // belt
        translate([-0.05, 0.5, -0.1]) cube([len + 0.1, 0.55, 0.11]);              // water table
        render() intersection() { wall_slab(len, gable); translate([-1, WAINT - 0.3, 0.01]) cube([len + 2, 0.3, 3]); }
    }
    paint("walls") render() intersection() { wall_slab(len, gable); translate([-1, WAINT, -1]) cube([len + 2, 60, 3]); }
    paint("trim") for (b = braces) knee(b, gable ? rake_v(len, b) - 0.05 : PLATE - 0.08, gable ? RAKE - 0.5 : OV - 0.6, gable ? 0 : R);
}
module face(side) {
    if (side == 0) FT() rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
GBR = [0.5, 6, W / 2, W - 6, W - 0.5];                                  // knee braces under each rake
LBR = [0.9, 38, 46.5, 55, 63.6, 71.9, 79.7, L - 0.9];                   // along both eaves, clear of the bays (x)
LBR_TOWN  = concat([6.7], LBR);
LBR_TRACK = [for (x = concat([8.4], LBR)) L - x];                       // u runs from x = L

// ---- bays: squared, one storey, roofed by the main eave ------------------------------------------
BAYH = PLATE - R * BAYD - 0.15;                             // top of the bay under the eave
BW = BAYX[1] - BAYX[0];
// drawn on the track side; the town bay is the same box mirrored with its own windows
module bay_box() FT() {
    x0 = BAYX[0];
    paint("wainscot") {
        difference() {
            translate([x0, W - 0.01, 0.6]) cube([BW, BAYD, WAINT - 0.6]);
            for (v = [1.1 : 0.6 : WAINT - 0.4]) { translate([x0 - 1, W + BAYD - 0.01 - GROOVE, v]) cube([BW + 2, 1, 0.06]);
                for (u = [x0 - 1 + GROOVE, x0 + BW - GROOVE]) translate([u, W, v]) cube([1, BAYD + 1, 0.06]); }
        }
        translate([x0 - 0.12, W, WAINT - 0.32]) cube([BW + 0.24, BAYD + 0.15, 0.32]);
    }
    paint("walls") difference() {
        translate([x0, W - 0.01, WAINT]) cube([BW, BAYD, BAYH - WAINT]);
        for (v = [WAINT + 0.36 : 0.36 : BAYH - 0.2]) { translate([x0 - 1, W + BAYD - 0.01 - GROOVE, v]) cube([BW + 2, 1, 0.05]);
            for (u = [x0 - 1 + GROOVE, x0 + BW - GROOVE]) translate([u, W, v]) cube([1, BAYD + 1, 0.05]); }
    }
}
module bay_track() {
    bay_box();
    FT() for (k = [-3.95, 0, 3.95]) translate([(BAYX[0] + BAYX[1]) / 2 + k, W + BAYD - 0.02, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        win_one(2.9, 5.4, WAINT, 0);
}
module bay_town() {
    translate([0, ft(W), 0]) mirror([0, 1, 0]) bay_box();
    FT() for (k = [-3.55, 3.35]) translate([(BAYX[0] + BAYX[1]) / 2 + k, -BAYD + 0.02, 0]) rotate([90, 0, 0]) scale(SCALE / 304.8)
        win_any(1.95, 3.6, 6.5, 1, 1);
}

// ---- roof: flat panels; ERA 1 shingle courses, ERA 2 standing seams; fascia and barge boards ------
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        if (ERA == 1) for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
        else for (u = [0.1 : 1.5 : Lr - 0.3]) translate([u + 0.1, -1, T - max(0.12, 0.3 * SCALE / 304.8)]) cube([min(1.5, Lr - u) - max(0.12, 0.35 * SCALE / 304.8), S + 2, 1]);
    }
    paint("fascia") {
        translate([0, S - 0.15, -0.35]) cube([Lr, 0.15, 0.36]);                        // fascia
        for (u = [0, Lr - 0.22]) translate([u, 0, -0.45]) cube([0.22, S, 0.46]);       // barge boards
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimney: ERA 1 brick stack astride the ridge; ERA 2 metal flue on the track-side slope ------
CHTOP = RIDGE + (ERA == 2 ? 2.2 : 3.0);
module chimney() FT() paint(ERA == 2 ? "iron" : "chimney") difference() {
    if (ERA == 2) translate([CHIM[0], CHIM[1], PLATE]) {
        cylinder(r = 0.33, h = CHTOP - PLATE, $fn = 24);
        translate([0, 0, CHTOP - PLATE - 0.3]) cylinder(r = 0.55, h = 0.3, $fn = 24);
        cylinder(r = 0.7, h = RIDGE - 1.2 - PLATE, $fn = 24);                          // flashing collar
    }
    else {
        translate([CHIM[0] - 0.9, CHIM[1] - 0.9, PLATE]) cube([1.8, 1.8, CHTOP - PLATE]);
        translate([CHIM[0] - 1.1, CHIM[1] - 1.1, CHTOP - 0.7]) cube([2.2, 2.2, 0.45]);
    }
    translate([CHIM[0] - 3, 0, 0]) rotate([90, 0, 90]) linear_extrude(6)
        polygon([[-5, -5], [W + 5, -5], [W + 5, RIDGE - R * (W / 2 + 5) - 0.05], [W / 2, RIDGE - 0.05], [-5, RIDGE - R * (W / 2 + 5) - 0.05]]);
}

// ---- name boards ---------------------------------------------------------------------------------
module board(u, v, w, h, txt, size) {
    paint("sign") translate([u - w / 2, v, -0.2]) cube([w, h, 0.2]);
    paint("letters") translate([u, v + h / 2, -0.3])
        linear_extrude(0.12) text(txt, size = size, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module boards() {
    if (ERA == 1) for (side = [2, 3]) face(side) board(W / 2, 11.0, 7.0, 1.3, "MONROE", 0.85);
    else { face(2) board(W / 2, 10.2, 9.6, 2.4, "HAIR DEPOT", 1.05); }
}
module town_board() if (ERA == 2) face(0) board(75.8 + 4.8, 6.8, 9.6, 2.3, "HAIR DEPOT", 1.05);   // loose banner, not on the print

// ---- platforms -----------------------------------------------------------------------------------
TPL = [-8, L + 16, 12, 0.6];                         // ERA 1 track platform: x0, length, width, height (ESTIMATE)
DK = [9.5, L - 9.5, 5.5];                            // ERA 2 deck along the track side: x0, length, width
function in_bay_x(x) = x > BAYX[0] - 0.4 && x < BAYX[1] + 0.4;
module platform() FT() paint("platform") {
    if (ERA == 1) difference() {
        translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
        translate([BAYX[0] - 0.05, W - 1, -1]) cube([BW + 0.1, BAYD + 1.15, 3]);
        for (y = [W + 0.5 : 0.5 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
    } else {
        y1 = W + DK[2];
        difference() {
            translate([DK[0], W, FLOOR - 0.45]) cube([DK[1], DK[2], 0.3]);
            translate([BAYX[0] - 0.05, W - 1, -1]) cube([BW + 0.1, BAYD + 1.15, 5]);
            for (x = [DK[0] + 0.5 : 0.5 : DK[0] + DK[1] - 0.2]) translate([x, W - 1, FLOOR - 0.19]) cube([0.04, DK[2] + 2, 1]);
        }
        for (x = [DK[0] : (DK[1] - 0.35) / 10 : DK[0] + DK[1]]) {                              // posts to the ground and the rail
            translate([x, y1 - 0.35, 0]) cube([0.35, 0.35, FLOOR + 3]);
            if (!in_bay_x(x)) translate([x, W + 0.2, 0]) cube([0.35, 0.35, FLOOR - 0.2]);
        }
        translate([DK[0], y1 - 0.45, FLOOR + 2.85]) cube([DK[1], 0.5, 0.2]);
        translate([DK[0], y1 - 0.3, FLOOR + 1.3]) cube([DK[1], 0.2, 0.4]);
        translate([DK[0] - 1, W + 0.3, 0]) cube([1.05, DK[2] - 0.6, 0.75]);                     // step at the west end
    }
}
module stoop() FT() paint("platform") {
    if (ERA == 1) { translate([40.3, -1.1, 0]) cube([4, 1.1, 0.95]); translate([40.3, -2.2, 0]) cube([4, 1.15, 0.5]); }
    else {
        translate([39, -4, 0]) cube([5.6, 4, FLOOR - 0.15]);
        for (k = [0, 1]) translate([44.55 + k, -4, 0]) cube([1.05, 4, 0.8 - 0.4 * k]);          // steps to the east
        for (x = [39, 44.25]) translate([x, -4, 0]) cube([0.35, 0.35, FLOOR + 3]);
        for (v = [1.4, 2.85]) translate([39, -3.95, FLOOR + v]) cube([5.6, 0.25, 0.25]);
        translate([39, -0.35, 0]) cube([0.35, 0.35, FLOOR + 3]);
        for (v = [1.4, 2.85]) translate([39.05, -4, FLOOR + v]) cube([0.25, 4, 0.25]);
    }
}

// ---- the body ------------------------------------------------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false, LBR_TOWN);
    face(1) wall_painted(L, false, LBR_TRACK);
    face(2) wall_painted(W, true, GBR);
    face(3) wall_painted(W, true, GBR);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) translate([0, 0, -0.05]) win_any(o[2], o[3], o[4], o[5], o[6]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) translate([0, 0, -0.05]) any_door(o[2], o[3], o[4]);
    if (with_bay) { bay_track(); bay_town(); }
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}
module assembled() {
    if (CUT == 2) intersection() { union() { body(); interior(); } fbox(-30, -30, -1, L + 60, W + 60, FLOOR + 7.5); }
    else { body(); town_board(); interior(); }
    if (CUT == 0) { main_roof(); chimney(); }
    platform();  stoop();
}

// ---- interior (ESTIMATE layout, see the header) --------------------------------------------------
CEIL = FLOOR + 11;                     // ceiling
PX = [15.5, 30, 46.6];                 // partitions: waiting room | office | second waiting room | freight room
PT = 0.4;                              // partition thickness
DY = 5;                                // partition doors, y (town side of the middle)
function opens(side) = concat(
    [for (o = WINS) if (o[1] == side) for (k = o[5] ? [-1, 1] : [0]) [o[0] + k * (o[2] / 2 + 0.35), o[2], o[3], o[4], 0]],
    [for (o = DOORS) if (o[1] == side) [o[0], o[2], o[3], FLOOR, 1]]);
function ucoord(side, x) = side == 1 ? L - x : side == 2 ? W - x : x;
// [side, u of the opening, length, sill, height] : the bays seen from inside
BAYIN = [[1, L - BAYX[1] + 0.6, BW - 1.2, WAINT, 5.4], [0, BAYX[0] + 0.6, BW - 1.2, 6.5, 3.6]];
module lining(side, len) face(side) {
    paint("lining") difference() {
        translate([TW, FLOOR, TW]) cube([len - 2 * TW, CEIL - FLOOR, 0.06]);
        for (o = opens(side)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW - 0.1]) cube([o[1], o[2], 0.3]);
        for (b = BAYIN) if (b[0] == side) translate([b[1], b[3], TW - 0.1]) cube([b[2], b[4], 0.3]);
    }
    for (o = opens(side)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW + 0.02]) {
        if (o[4] == 0) { paint("glass") cube([o[1], o[2], 0.04]);
                         paint("furniture") { translate([0, o[2] / 2 - 0.08, 0]) cube([o[1], 0.16, 0.12]);
                                         for (u = [-0.3, o[1]]) translate([u, -0.3, 0]) cube([0.3, o[2] + 0.6, 0.12]);
                                         translate([-0.3, -0.35, 0]) cube([o[1] + 0.6, 0.35, 0.3]); } }
        else paint("furniture") cube([o[1], o[2], 0.12]);
    }
    for (b = BAYIN) if (b[0] == side) translate([b[1], b[3], TW + 0.02]) {
        paint("glass") cube([b[2], b[4], 0.04]);
        paint("furniture") for (k = [0 : 3]) translate([k * (b[2] - 0.3) / 3, 0, 0]) cube([0.3, b[4], 0.12]);
    }
}
module linings() { lining(0, L); lining(1, L); lining(2, W); lining(3, W); }

module partition(x, doory, tw) {     // tw = ticket window y (0 = none)
    paint("lining") difference() {
        translate([x - PT / 2, TW + 0.07, FLOOR]) cube([PT, W - 2 * TW - 0.14, CEIL - FLOOR]);
        translate([x - 1, doory - 1.5, FLOOR - 0.1]) cube([2, 3, 7.1]);
        if (tw) translate([x - 1, tw - 1.2, FLOOR + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        for (s = [-1, 1]) translate([x - PT / 2 - 0.1, doory + s * 1.62 - 0.15, FLOOR]) cube([PT + 0.2, 0.3, 7.3]);   // door casing
        translate([x - PT / 2 - 0.1, doory - 1.8, FLOOR + 6.96]) cube([PT + 0.2, 3.6, 0.34]);
        for (y = [[TW + 0.07, doory - 1.5], [doory + 1.5, W - TW - 0.07]])
            translate([x - PT / 2 - 0.1, y[0], FLOOR]) cube([PT + 0.2, y[1] - y[0], 0.5]);                             // baseboard
        if (tw) { translate([x - 0.45, tw - 1.5, FLOOR + 3.4]) cube([1.65, 3, 0.2]);                                   // ticket shelf
                  for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, tw + k - 0.04, FLOOR + 3.6]) cube([0.1, 0.08, 2.4]); }
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();   // feet (inside FT)
module wall_bench(x0, y0, len, a) paint("furniture") rotate_about(x0, y0, a) {   // back along local y = y0, seat toward +y
    translate([x0, y0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
    translate([x0, y0, FLOOR + 1.4]) cube([len, 0.15, 1.75]);
    for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, FLOOR]) cube([0.2, 1.6, 1.45]);
}
module double_bench(x, y, len) paint("furniture") translate([x, y, FLOOR]) {
    cube([len, 0.2, 3.1]); translate([0, -1.6, 1.4]) cube([len, 3.4, 0.15]);
    for (u = [0, len / 2 - 0.1, len - 0.2]) translate([u, -1.6, 0]) cube([0.2, 3.4, 1.45]);
}
module stove(x, y) paint("iron") {
    translate([x, y, FLOOR]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.85, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        translate([0, 0, 3.8]) cylinder(r = 0.22, h = CEIL - FLOOR - 3.8, $fn = 12); }
    translate([x - 1.6, y - 1.6, FLOOR - 0.02]) cube([3.2, 3.2, 0.08]);                     // stove board
}
module chair(x, y) paint("furniture") translate([x, y, FLOOR]) { cube([1.4, 1.4, 1.5]); translate([0, 1.25, 1.45]) cube([1.4, 0.15, 1.6]); }
module interior_fit() FT() {
    paint("floor") difference() {                                                    // floor, plank lines
        translate([TW + 0.01, TW + 0.01, 0.5]) cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, FLOOR - 0.5]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        for (k = [0 : 3]) translate([TW + 0.6 + k * (L - 2 * TW) / 4, TW + 0.6, 0]) cube([(L - 2 * TW) / 4 - 1.2, W - 2 * TW - 1.2, FLOOR - 0.4]);   // hollow underneath
    }
    partition(PX[0], DY, 15);
    partition(PX[1], DY, 15);
    partition(PX[2], DY, 0);
    // waiting room (west): benches on the end wall and beside the office, a double bench, stove
    wall_bench(TW + 0.1, 21, 16, -90);
    wall_bench(PX[0] - 0.35, 7.2, 6, 90);
    double_bench(4.6, 14, 6);
    stove(9, 7.5);
    // office: telegraph table across the track bay, agent's desk under the town bay, safe, ticket cases
    paint("furniture") {
        translate([BAYX[0] + 1.2, W - TW - 2.4, FLOOR + 2.5]) cube([BW - 2.4, 2.3, 0.15]);
        for (u = [BAYX[0] + 1.3, 22.6, BAYX[1] - 1.5]) translate([u, W - TW - 2.3, FLOOR]) cube([0.2, 2.1, 2.55]);
        translate([20, TW + 0.15, FLOOR]) { cube([5.2, 2.6, 2.5]); translate([0, 0, 2.45]) cube([5.2, 2.6, 0.17]); translate([0, 0, 2.6]) cube([5.2, 0.8, 1.0]); }
        for (x = [PX[0] + PT / 2, PX[1] - PT / 2 - 1.5]) translate([x, 16.9, FLOOR]) cube([1.5, 3.0, 5.6]);   // ticket cases
    }
    chair(21.9, 3.4);  rotate_about(23.1, 19, 180) chair(23.1, 19);
    paint("iron") translate([PX[1] - PT / 2 - 2.6, TW + 0.2, FLOOR - 0.02]) cube([2.4, 2.2, 3.7]);            // safe
    // second waiting room / express: benches, stove under the chimney
    wall_bench(PX[1] + 0.35, 13.2, 5.8, -90);
    wall_bench(PX[2] - 0.35, 8, 13, 90);
    double_bench(35, 16.5, 5.5);
    stove(33.4, 11.8);
    // freight room: platform scale, crates, barrels, hand truck
    paint("furniture") {
        translate([57, 10, FLOOR - 0.02]) cube([6, 4.5, 0.14]);
        translate([56.4, 11.8, FLOOR]) { cube([0.4, 0.4, 4.7]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[82, 1.2, 2.5, 2, 2], [84.6, 1.2, 2.4, 3, 2.6], [78.6, 1.2, 3, 2.4, 1.6], [82, 3.4, 2, 2, 1.7], [49, 20, 3, 2.4, 2.2], [52.2, 20.3, 2, 2, 1.6]])
            translate([c[0], c[1], FLOOR - 0.02]) cube([c[2], c[3], c[4]]);
        translate([82.2, 1.4, FLOOR + 1.95]) cube([2, 1.6, 1.4]);
        for (b = [[85.8, 21.6], [83.4, 21.8], [85.6, 19.2], [49.2, 2], [51.6, 2]]) translate([b[0], b[1], FLOOR - 0.02]) cylinder(r = 1, h = 2.9, $fn = 20);
        translate([72.5, 14, FLOOR + 1.2]) { cube([7, 3.4, 0.25]); for (y = [0, 3.15]) translate([0, y, 0]) cube([0.25, 0.25, 2.6]); translate([0, 0, 2.4]) cube([0.25, 3.4, 0.25]); }
        for (x = [73.6, 77.9], y = [13.95, 17.1]) translate([x, y, FLOOR + 0.62]) rotate([-90, 0, 0]) cylinder(r = 0.66, h = 0.35, $fn = 20);   // baggage truck
        for (x = [73.45, 77.75]) translate([x, 14, FLOOR + 0.5]) cube([0.3, 3.4, 0.75]);
    }
}
module interior() { if (INTERIOR) { linings(); interior_fit(); } }

// ---- kit: lay parts flat and cut them to the print bed -------------------------------------------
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
OUT = 4.2;                             // how far braces stand off a wall
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -OUT, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "end_waiting") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-OUT, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "end_freight") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "bay_track") translate([ft(BAYX[1] + 0.3), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_track(); fbox(BAYX[0] - 0.5, W, 0, BW + 1, BAYD + 1, PLATE); }
    if (PART == "bay_town") translate([-ft(BAYX[0] - 0.3), 0, 0]) rotate([-90, 0, 0])
        intersection() { bay_town(); fbox(BAYX[0] - 0.5, -BAYD - 1, 0, BW + 1, BAYD + 1, PLATE); }
    if (PART == "interior") tiles(L - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(0.5)]) interior_fit();
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "platform") { if (ERA == 1) tiles(TPL[1], TPL[2]) translate([-ft(TPL[0]), -ft(W), 0]) platform();
                              else tiles(DK[1] + 1, DK[2] + 0.1) translate([-ft(DK[0] - 1), -ft(W), 0]) platform(); }
    if (PART == "stoop") translate([-ft(39), ft(4), 0]) stoop();
}

if (PART == "all") assembled(); else kit();
echo(str("Monroe depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
