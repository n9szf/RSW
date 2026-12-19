// =====================================================================
//  MILWAUKEE ROAD - TACOMA JUNCTION, WASH. SUBSTATION No. 28 (c.1919-20)
//  with the rooftop electric sign  "THE OLYMPIAN - BEST TO THE EAST"
//  West end of the Coast Division electrification, at the junction west of Fife where one
//  track ran north to the Tideflats yard and shops and the other on into Tacoma.
//  100 kV AC in (line from Renton), 3,000 V DC out through two 2,000 kW General Electric
//  motor-generator sets (4,000 kW).  Building razed; the site is bare ground today.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE KIT MODEL - stand-alone, no libraries.
//
//  KNOWN
//   - 1919 Journal of Electricity (1 Apr 1919): the eight Coast substations are brick, T plan,
//     high-tension room at the rear and motor-generator room in front, flat tar-and-gravel
//     roofs (gabled only at Cle Elum and Hyak). Tacoma: General Electric, two units.
//   - 1920 CM&StP brochure "Over the Mountains by Electric Power": Tacoma No. 28, 2 units,
//     4,000 kW; the Coast Division power dispatcher sat at Tacoma.
//   - MPL Milwaukee Road Archives 8479 (drawing, In Copyright - reference only): "Proposed
//     electrically lit sign, Tacoma Junction Substation", E.J. Wallace Electric Signs, Tacoma.
//     Scale 3/8 in = 1 ft, sign 49 x 72 ft, about 600 25-watt lamps, 4 reflectors.
//     Elevation: two lines of lamp-studded block letters, "THE OLYMPIAN" (7 ft 6 in letters)
//     over "BEST TO THE EAST", a tilted panel "The Chicago Milwaukee and St. Paul Railway"
//     between them, 9 steel posts at about 8 ft centres standing on timber sills.
//     The posts stand on TWO roof levels: about 33 ft of HIGH roof (parapet at its far end),
//     then a step down about 10.5 ft to about 40 ft of LOW roof, parapet at the other end.
//     So the sign runs ACROSS the building, rear wall to track wall, and the building is
//     about 73-74 ft deep there. Those depths are scaled off the drawing and used here.
//     The drawing is pencilled "Proposed for Tacoma Jct. Substation": NO photo found yet that
//     shows it built. (Renton No. 27 carried the same slogan on a different sign: a painted
//     billboard on its front roof lit by six gooseneck lamps - King County assessor photo.)
//   - MPL catalogue: 47 deg 14' 23.1" N, 122 deg 23' 26.4" W. Wikimapia 3640552 outlines a T
//     with the stem (front room) toward the main line, the line passing SOUTH of it.
//   - brownlg34 (Flickr 5756582159, sketch Dec 1978): red brick, vine-covered, flat roofs with
//     plain parapets, the rear block taller; tall multi-pane steel windows low, small high
//     windows under the parapet; a low entry vestibule with a door and steps.
//   - Google Earth (Shops, 9 Dec 2026): bare graded ground beside the tracks; nothing left.
//
//  ESTIMATE (flag - check against ICC valuation drawings or photos)
//   - High-tension room 84 x 34 ft (Journal gives 50 x 84 for the standard plan; the sign
//     drawing gives only about 33 ft of high roof, so 34 is used). Motor-generator room
//     60 x 40 ft, centred.  Parapet tops 36.5 ft (rear) and 26 ft (front).
//   - Every window, door, pilaster and the vestibule; bushings, arresters, feeder brackets.
//   - Which wall the sign stands over (here the middle of the front room, letters facing
//     WEST toward Tacoma; the high roof is on the viewer's left as on the drawing).
//   - Sign colours (white letters, red herald panel, dark steel) and lamp spacing.
//   - Track places.
//
//  INTERIOR (added 17 Dec 2026, nightly interior backfill - ALL ESTIMATE, no plan or interior photo seen):
//   concrete floors; motor-generator room (front): two 2,000 kW GE motor-generator sets on concrete
//   bases (motor, two DC generators, exciter in line), slate switchboard on the high-tension wall,
//   travelling crane on rails along the side walls, dispatcher's desk by the vestibule;
//   high-tension room (rear): six transformers in two banks, oil switch cells along the rear wall.
//  Units: drawn in FEET, scaled by 304.8 / SCALE to mm.
//  Axes: y = 0 is the REAR (north) wall, +y toward the track (south).
//        x = 0 is the EAST end, +x WEST (right-handed). z = 0 is grade.
//
//  SCALE: 29 = G (1:29), 48 = O (1:48), 87 = HO (1:87)
//  PART : "all"      everything in place (renders, checking) - not for printing
//         "walls"    brick shell with floor, windows, doors, pilasters, vestibule (upright)
//         "roof_ht"  rear roof insert (flat, tar)          "roof_mg" front roof insert
//         "details"  bushings, arresters, feeder brackets (laid out flat)
//         "sign_l"   rear half of the sign (u 0-37.5 ft), printed face up, posts + sills
//         "sign_r"   front half of the sign (u 37.5-73 ft); the halves join on post 5
//  LAMPS: true adds the lamp dots on the letters (best in O and G)
//  TILE : [i, j] cuts the chosen part into BED-sized pieces; [-1,-1] = whole.
//  PAINT: "" draws everything; a paint name draws only that colour (Blender script).
// =====================================================================
SCALE = 29;
PART  = "all";
PAINT = "";
TILE  = [-1, -1];
BED   = 240;
LAMPS = true;
SIGN  = true;          // the rooftop sign: drawn as PROPOSED (MPL 8479); not yet confirmed as built
SCENE = true;          // poles and rails around the building in PART "all"
INTERIOR = true;       // (17 Dec 2026, interior backfill) machines inside, PART "all" only - all ESTIMATE
DEPOT_ROOF = true;     // false leaves off the roof inserts and the sign, to look in from above

S = 304.8 / SCALE;

// ---- colours (estimates) ----
PAINTS = [["brick", "#8E3E30"], ["trim", "#6E4A3E"], ["stone", "#B0A898"], ["sash", "#3B3D3C"],
          ["glass", "#BFD6E0"], ["doors", "#5B4128"], ["roof", "#3E3C3A"], ["steel", "#3A3C3E"],
          ["porcelain", "#7A3B26"], ["wood", "#6B5B4A"], ["letters", "#E9E4D6"], ["herald", "#A3262A"],
          ["lamps", "#F3E6A6"], ["foundation", "#A8A398"], ["rail", "#5A4A3E"]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }
$fn = 24;

// ---- plan (feet) ----
WT = 1.5;                  // brick wall
FLOOR_T = 1.0;             // printed floor slab
DECK = 1.5;                // roof deck this far below the parapet top
RT = 0.8;                  // roof insert thickness
// rear high-tension room
HX0 = 0;  HL = 84; HY0 = 0;  HW = 34; HH = 36.5;
// front motor-generator room (the stem of the T)
MX0 = 12; ML = 60; MY0 = 34; MW = 40; MH = 26;
// low entry vestibule on the east side of the front room (brownlg34 sketch)
VX0 = MX0 - 9; VY0 = MY0 + 22; VL = 9; VW = 12; VH = 12;
Z_H = HH - DECK;           // high roof deck 35
Z_L = MH - DECK;           // low roof deck 24.5
TRACK_Y = MY0 + MW + 30;   // main line centre (estimate)
HB = [HX0, HL, HY0, HW];
MB = [MX0, ML, MY0, MW];
VB = [VX0, VL, VY0, VW];

// face placement: child in local x (along wall) / y (up) / +z outward.
// face 0 rear (y = y0), 1 track side (y = y1), 2 east (x = x0), 3 west (x = x1)
module at(face, u, B) {
    x0 = B[0]; x1 = B[0] + B[1]; y0 = B[2]; y1 = B[2] + B[3];
    if (face == 0) translate([u, y0, 0]) rotate([90, 0, 0]) children();
    if (face == 1) translate([u, y1, 0]) rotate([90, 0, 180]) children();
    if (face == 2) translate([x0, u, 0]) rotate([90, 0, -90]) children();
    if (face == 3) translate([x1, u, 0]) rotate([90, 0, 90]) children();
}

// ---- openings ----
module win_cut(w, h, sill, d = 0.6) translate([-w / 2, sill, -d]) cube([w, h, d + 0.2]);
module win_fill(w, h, sill, d = 0.6, nx = 4, ny = 6) translate([-w / 2, sill, -d]) {
    paint("glass") translate([0, 0, -0.05]) cube([w, h, 0.15]);
    paint("sash") {
        for (i = [0 : nx]) translate([i * w / nx - 0.09, 0, 0]) cube([0.18, h, 0.3]);
        for (j = [0 : ny]) translate([0, j * h / ny - 0.09, 0]) cube([w, 0.18, 0.3]);
    }
    paint("stone") translate([-0.4, -0.5, 0]) cube([w + 0.8, 0.5, d + 0.4]);      // sill
    paint("stone") translate([-0.5, h, 0]) cube([w + 1.0, 0.8, d + 0.25]);         // lintel
}
module door_cut(w, h, d = 0.6) translate([-w / 2, FLOOR_T, -d]) cube([w, h, d + 0.2]);
module door_fill(w, h, d = 0.6) translate([-w / 2, FLOOR_T, -d]) {
    paint("doors") cube([w, h, 0.25]);
    paint("glass") if (w < 6) translate([0.6, h - 3.2, 0.2]) cube([w - 1.2, 2.4, 0.1]);
    paint("trim") { if (w >= 6) translate([w / 2 - 0.1, 0, 0]) cube([0.2, h, 0.4]);
        for (z = [0.6, h / 2, h - 0.8]) translate([0, z, 0.25]) cube([w, 0.25, 0.12]); }
    paint("stone") translate([-0.6, h, 0]) cube([w + 1.2, 0.9, d + 0.3]);
}
// [face, u, kind, w, h, sill]   kind 0 window, 2 door
H_OPEN = concat(
    [for (i = [0 : 4]) [0, 8.4 + i * 16.8, 0, 6, 12, 4]],            // rear: 5 tall windows
    [for (i = [0 : 4]) [0, 8.4 + i * 16.8, 0, 6, 5, 25]],            // rear: 5 high windows
    [[1, 6, 0, 5, 12, 4], [1, 78, 0, 5, 12, 4]],                     // track side, outside the T stem
    [for (x = [24, 42, 60]) [1, x, 0, 7, 4.5, 28.5]],                 // clerestory over the front roof
    [[1, 6, 0, 5, 5, 25], [1, 78, 0, 5, 5, 25]],
    [[2, 9, 0, 5, 12, 4], [2, 24, 2, 8, 12, 0], [2, 17, 0, 5, 5, 25]],  // east end: line end, door
    [[3, 9, 0, 5, 12, 4], [3, 25, 0, 5, 12, 4], [3, 17, 0, 5, 5, 25]]   // west end
);
M_OPEN = concat(
    [[1, MX0 + 9, 0, 6, 12, 4], [1, MX0 + 51, 0, 6, 12, 4], [1, MX0 + 30, 2, 10, 14, 0]],  // track wall
    [for (x = [9, 21, 39, 51]) [1, MX0 + x, 0, 6, 3.5, 18.5]],                                // high row
    [[2, MY0 + 8, 0, 6, 12, 4], [2, MY0 + 8, 0, 6, 3.5, 18.5], [2, MY0 + 34, 0, 6, 3.5, 18.5]],  // east side
    [for (y = [8, 20, 32]) [3, MY0 + y, 0, 6, 12, 4]], [for (y = [8, 20, 32]) [3, MY0 + y, 0, 6, 3.5, 18.5]]   // west
);
V_OPEN = [[1, VX0 + 4.5, 2, 3.5, 8], [2, VY0 + 6, 0, 3, 5, 3.5]];   // vestibule door to the track side, window east
module cutters(L, B) for (o = L) at(o[0], o[1], B) { if (o[2] == 0) win_cut(o[3], o[4], o[5]); else door_cut(o[3], o[4]); }
module fills(L, B) for (o = L) at(o[0], o[1], B) {
    if (o[2] == 0) win_fill(o[3], o[4], o[5], 0.6, o[3] > 5.5 ? 4 : 3, o[4] > 8 ? 8 : 3);
    else door_fill(o[3], o[4]);
}
module pilaster(z0, z1, w = 2, d = 0.5) paint("brick") translate([-w / 2, z0, 0]) cube([w, z1 - z0, d]);
module band(len, z, h = 0.7, d = 0.5) paint("trim") translate([-len / 2, z, 0]) cube([len, h, d]);

// ---- walls ----
module box(B, h) translate([B[0], B[2], 0]) cube([B[1], B[3], h]);
module walls() {
    paint("brick") difference() {
        union() { box(HB, HH); box(MB, MH); box(VB, VH); }
        translate([HX0 + WT, HY0 + WT, FLOOR_T]) cube([HL - 2 * WT, HW - 2 * WT, 100]);
        translate([MX0 + WT, MY0, FLOOR_T]) cube([ML - 2 * WT, MW - WT, 100]);         // shares the HT front wall
        translate([VX0 + WT, VY0 + WT, FLOOR_T]) cube([VL - WT, VW - 2 * WT, VH - DECK - FLOOR_T]);
        translate([VX0 + WT, VY0 + WT, VH - DECK + RT]) cube([VL - WT, VW - 2 * WT, 10]);   // vestibule parapet well
        cutters(H_OPEN, HB); cutters(M_OPEN, MB); cutters(V_OPEN, VB);
    }
    // roof-insert ledges inside the parapets (0.8 ft wide strips)
    paint("brick") {
        difference() { translate([HX0 + WT, HY0 + WT, Z_H - RT - 0.8]) cube([HL - 2 * WT, HW - 2 * WT, 0.8]);
                       translate([HX0 + WT + 0.8, HY0 + WT + 0.8, Z_H - RT - 1]) cube([HL - 2 * WT - 1.6, HW - 2 * WT - 1.6, 2]); }
        difference() { translate([MX0 + WT, MY0, Z_L - RT - 0.8]) cube([ML - 2 * WT, MW - WT, 0.8]);
                       translate([MX0 + WT + 0.8, MY0 + 0.8, Z_L - RT - 1]) cube([ML - 2 * WT - 1.6, MW - WT - 1.6, 2]); }
        translate([VX0 + WT, VY0 + WT, VH - DECK]) cube([VL - WT, VW - 2 * WT, RT]);   // vestibule roof is part of the wall print
    }
    paint("roof") translate([VX0 + WT, VY0 + WT, VH - DECK + RT - 0.05]) cube([VL - WT, VW - 2 * WT, 0.1]);
    fills(H_OPEN, HB); fills(M_OPEN, MB); fills(V_OPEN, VB);
    // pilasters between bays, belt over the low windows, corbel band and concrete coping
    for (i = [0 : 5]) at(0, 0.75 + i * (HL - 1.5) / 5, HB) pilaster(0.6, HH - 2.5, i == 0 || i == 5 ? 2.6 : 2);
    for (u = [0.75, 11.25, 72.75, 83.25]) at(1, u, HB) pilaster(0.6, HH - 2.5);
    for (u = [0.75, 33.25]) { at(2, u, HB) pilaster(0.6, HH - 2.5); at(3, u, HB) pilaster(0.6, HH - 2.5); }
    for (u = [MX0 + 0.75, MX0 + 15, MX0 + 45, MX0 + ML - 0.75]) at(1, u, MB) pilaster(0.6, MH - 2.5);
    for (u = [MY0 + 14, MY0 + 26, MY0 + MW - 0.75]) { at(2, u, MB) pilaster(0.6, MH - 2.5); at(3, u, MB) pilaster(0.6, MH - 2.5); }
    module bands(len, h, belt) { band(len, belt, 0.7, 0.6); band(len + 0.6, h - 3, 0.6, 0.8); }
    at(0, HL / 2, HB) bands(HL + 0.6, HH, 17.5);
    for (f = [2, 3]) at(f, HW / 2, HB) bands(HW + 0.6, HH, 17.5);
    at(1, MX0 / 2 - 0.15, HB) bands(MX0 + 0.3, HH, 17.5);
    at(1, (MX0 + ML + HL) / 2 + 0.15, HB) bands(HL - MX0 - ML + 0.3, HH, 17.5);
    at(1, (MX0 + ML / 2), HB) band(ML - 0.2, HH - 3, 0.6, 0.8);
    at(1, MX0 + ML / 2, MB) bands(ML + 0.6, MH, 17);
    for (f = [2, 3]) at(f, MY0 + MW / 2, MB) bands(MW + 0.6, MH, 17);
    // concrete coping on every parapet
    paint("stone") {
        difference() { translate([HX0 - 0.2, HY0 - 0.2, HH]) cube([HL + 0.4, HW + 0.4, 0.4]);
                       translate([HX0 + WT, HY0 + WT, HH - 1]) cube([HL - 2 * WT, HW - 2 * WT, 2]); }
        difference() { translate([MX0 - 0.2, MY0, MH]) cube([ML + 0.4, MW + 0.2, 0.4]);
                       translate([MX0 + WT, MY0 - 1, MH - 1]) cube([ML - 2 * WT, MW - WT + 1, 2]); }
        difference() { translate([VX0 - 0.2, VY0 - 0.2, VH]) cube([VL + 0.2, VW + 0.4, 0.4]);
                       translate([VX0 + WT, VY0 + WT, VH - 1]) cube([VL, VW - 2 * WT, 2]); }
    }
    // concrete steps at the vestibule door
    paint("stone") for (k = [0 : 2]) translate([VX0 + 2.5, VY0 + VW, 0]) cube([4, 3 - k, 0.33 * (k + 1)]);
    // concrete water table
    paint("foundation") { translate([HX0 - 0.3, HY0 - 0.3, 0]) cube([HL + 0.6, HW + 0.6, 0.8]);
                          translate([MX0 - 0.3, MY0, 0]) cube([ML + 0.6, MW + 0.3, 0.8]);
                          translate([VX0 - 0.3, VY0 - 0.3, 0]) cube([VL + 0.3, VW + 0.6, 0.8]); }
}


// ---- interior (17 Dec 2026 backfill, ESTIMATE) ----
module mg_set(x, y) {      // one motor-generator set, axis along y (toward the track)
    paint("stone") translate([x - 5, y, FLOOR_T]) cube([10, 26, 1.5]);
    z = FLOOR_T + 1.5;
    paint("steel") {
        translate([x, y + 4, z + 4]) rotate([-90, 0, 0]) cylinder(r = 3.6, h = 7);        // synchronous motor
        for (k = [0, 1]) translate([x, y + 12 + k * 6.5, z + 3.6]) rotate([-90, 0, 0]) cylinder(r = 3.2, h = 5.5);   // DC generators
        translate([x, y + 1, z + 2.5]) rotate([-90, 0, 0]) cylinder(r = 1.6, h = 3);       // exciter
        translate([x - 0.4, y + 1, z + 2.1]) cube([0.8, 24, 0.8]);                         // shaft
        for (yy = [y + 3, y + 11, y + 24.5]) translate([x - 2.5, yy, z]) cube([5, 0.8, 2.6]);  // pedestals
    }
}
module interior() {
    paint("stone") { translate([HX0 + WT, HY0 + WT, FLOOR_T - 0.05]) cube([HL - 2 * WT, HW - 2 * WT, 0.1]);
                     translate([MX0 + WT, MY0, FLOOR_T - 0.05]) cube([ML - 2 * WT, MW - WT, 0.1]); }
    mg_set(MX0 + 18, MY0 + 7); mg_set(MX0 + 42, MY0 + 7);
    // slate switchboard on the high-tension (north) wall of the M-G room
    paint("sash") translate([MX0 + 8, MY0 + 0.1, FLOOR_T]) cube([44, 1.2, 8]);
    paint("steel") for (i = [0 : 10]) translate([MX0 + 9.5 + i * 4, MY0 + 1.3, FLOOR_T + 5]) cube([1.2, 0.3, 1.2]);
    // travelling crane: rails on the side walls, one bridge
    paint("steel") { for (x = [MX0 + WT, MX0 + ML - WT - 1]) translate([x, MY0 + 1, MH - 7]) cube([1, MW - WT - 2, 0.8]);
                     translate([MX0 + WT, MY0 + 22, MH - 6.2]) cube([ML - 2 * WT, 1.6, 1.4]);
                     translate([MX0 + 30, MY0 + 21.5, MH - 8]) cube([2.5, 2.6, 1.8]); }
    // dispatcher's desk and chair by the vestibule
    paint("trim") { translate([MX0 + 2, MY0 + 26, FLOOR_T]) cube([5, 2.5, 2.6]); translate([MX0 + 3.5, MY0 + 29, FLOOR_T]) cube([1.5, 1.5, 1.6]); }
    // high-tension room: two banks of three transformers, oil switch cells on the rear wall
    paint("sash") for (b = [0, 1]) for (i = [0 : 2]) translate([HX0 + 14 + b * 36 + i * 8, HY0 + 14, FLOOR_T]) {
        cube([5.5, 6, 11]); for (k = [0 : 2]) translate([k * 2 + 0.6, 2.4, 11]) cylinder(r = 0.35, h = 3);
    }
    paint("brick") for (i = [0 : 9]) translate([HX0 + 4 + i * 7.6, HY0 + WT, FLOOR_T]) difference() {
        cube([6.8, 5, 12]); translate([0.4, 0.4, 0.4]) cube([6, 5, 11.2]); }
    paint("steel") for (i = [0 : 9]) translate([HX0 + 7.4 + i * 7.6, HY0 + WT + 2.5, FLOOR_T + 1]) cylinder(r = 1, h = 5);
}

// ---- roof inserts (tar and gravel, flat) ----
module roof_ht() paint("roof") translate([HX0 + WT + 0.05, HY0 + WT + 0.05, Z_H - RT]) cube([HL - 2 * WT - 0.1, HW - 2 * WT - 0.1, RT]);
module roof_mg() paint("roof") translate([MX0 + WT + 0.05, MY0 + 0.05, Z_L - RT]) cube([ML - 2 * WT - 0.1, MW - WT - 0.1, RT]);

// ---- roof and wall equipment ----
module bushing() {
    paint("steel") translate([-0.8, -0.8, 0]) cube([1.6, 1.6, 1]);
    paint("porcelain") translate([0, 0, 1]) { cylinder(r = 0.45, h = 6);
        for (k = [0 : 7]) translate([0, 0, 0.5 + k * 0.7]) cylinder(r = 0.85, h = 0.25); }
}
module arrester() paint("steel") { cylinder(r = 1.4, h = 4.5); translate([0, 0, 4.5]) cylinder(r1 = 1.4, r2 = 0.3, h = 1); }
module feeder_local() {     // 3,000 V DC outlet bracket, local: wall at z=0, arm along +z
    paint("steel") { translate([-0.25, 20, 0]) cube([0.5, 0.5, 5]);
        hull() { translate([-0.2, 16, 0]) cube([0.4, 0.4, 0.4]); translate([-0.2, 20, 4.5]) cube([0.4, 0.4, 0.4]); } }
    paint("porcelain") translate([0, 20.5, 4.5]) rotate([-90, 0, 0]) cylinder(r = 0.5, h = 1.2);
}
BUSH = [for (y = [6, 11, 16, 21, 26]) [4, y]];   // line in at the EAST end (from Renton)
ARR  = [[12, 9], [12, 17], [12, 25]];
module details() {
    for (b = BUSH) translate([b[0], b[1], Z_H]) bushing();
    for (a = ARR) translate([a[0], a[1], Z_H]) arrester();
    for (x = [MX0 + 20, MX0 + 40]) at(1, x, MB) feeder_local();
}
module details_print() {
    for (i = [0 : len(BUSH) - 1]) translate([3 + i * 3, 3, 0]) bushing();
    for (i = [0 : 2]) translate([4 + i * 4, 9, 0]) arrester();
    for (i = [0 : 1]) translate([3 + i * 7, 14 - 16, 0]) feeder_flat();
}
module feeder_flat() {      // the bracket laid flat (arm and brace in the bed plane)
    paint("steel") { translate([-0.25, 20, 0]) cube([5, 0.5, 0.5]);
        hull() { translate([0, 16, 0]) cube([0.4, 0.4, 0.4]); translate([4.5, 20, 0]) cube([0.4, 0.4, 0.4]); } }
    paint("porcelain") translate([4.5, 20.25, 0.5]) rotate([0, 90, 0]) cylinder(r = 0.5, h = 1.2);
}

// =====================================================================
//  THE SIGN (MPL 8479).  Local 2D frame as the viewer sees it from the west:
//  u = 0 at the left (rear, north) end, u to the right (track side); v = height above grade.
// =====================================================================
SIGN_X  = MX0 + ML / 2;      // plane of the sign (estimate: middle of the front room)
SIGN_Y0 = HY0 + 0.5;         // u = 0
SIGN_TOP = Z_L + 47.6;       // 72.1 ft above grade
SL = 72;                     // sign length
SD = 0.8;                    // letter depth
POSTS = [5, 13, 21, 29, 37.5, 45.5, 53.5, 61.5, 69];
U_STEP = HW - SIGN_Y0 + 0;   // where the high roof ends (u = 33.5)
ROW1 = [SIGN_TOP - 7.5, SIGN_TOP];          // THE OLYMPIAN
ROW2 = [Z_L + 14.1, Z_L + 20.3];            // BEST TO THE EAST
FONT  = "Liberation Sans:style=Bold";
FONTI = "Liberation Sans:style=Bold Italic";
// word placed to fill a box [u0, v0, w, h]
module word(t, u0, v0, w, h, f = FONT) translate([u0, v0]) resize([w, h]) text(t, size = 10, font = f, halign = "left", valign = "baseline");
module letters2d() {
    word("THE", 0.6, ROW1[0] + 0.3, 11.2, 6.0, FONTI);
    word("OLYMPIAN", 13.5, ROW1[0], 58.5, 7.5);
    word("BEST", 0.6, ROW2[0], 21.5, 6.2);
    word("TO THE", 26.5, ROW2[0] + 0.9, 20.5, 4.4, FONTI);
    word("EAST", 51, ROW2[0], 21, 6.2);
}
HER_C = [38.5, Z_L + 30.6]; HER_A = -11; HER_W = 17; HER_H = 13;
module herald2d() translate(HER_C) rotate(HER_A) square([HER_W, HER_H], center = true);
module herald_text2d() translate(HER_C) rotate(HER_A) {
    translate([-4.5, 4.4]) resize([6.5, 1.5]) text("THE CHICAGO", size = 10, font = FONTI, halign = "center");
    translate([0, 0.9]) resize([14.5, 2.8]) text("MILWAUKEE", size = 10, font = FONTI, halign = "center");
    translate([0, -2.4]) resize([12, 2.0]) text("AND ST. PAUL", size = 10, font = FONTI, halign = "center");
    translate([3.2, -5.4]) resize([7, 1.7]) text("RAILWAY", size = 10, font = FONTI, halign = "center");
}
module lampdots2d() intersection() {
    offset(delta = -0.35) letters2d();
    for (i = [0 : 72], j = [0 : 60]) translate([i * 1.0 + 0.5, Z_L + 13 + j * 1.0]) circle(r = 0.24, $fn = 8);
}
function post_foot(u) = u < U_STEP ? Z_H + 1 : Z_L + 1;   // timber sill 1 ft deep under each post
// the whole sign in its local frame: x = u, y = v, z = depth toward the viewer (0 = back)
module sign_local() {
    paint("steel") {
        for (p = POSTS) translate([p - 0.4, post_foot(p), 0]) cube([0.8, SIGN_TOP - post_foot(p), 0.6]);
        for (r = [ROW1, ROW2], v = [r[0] - 0.3, r[1] - 0.2, (r[0] + r[1]) / 2 - 0.2]) translate([0, v, 0]) cube([SL, 0.5, 0.5]);   // top, bottom and hidden middle stringers (every letter sits on the middle one)
        for (v = [ROW2[1] + 4, ROW1[0] - 4]) translate([POSTS[0], v, 0]) cube([POSTS[8] - POSTS[0], 0.35, 0.4]);  // ties
        // diagonal braces in the two outer bays
        for (b = [[POSTS[0], POSTS[1]], [POSTS[7], POSTS[8]]]) hull() {
            translate([b[0] - 0.2, ROW2[1], 0]) cube([0.4, 0.4, 0.4]); translate([b[1] - 0.2, ROW1[0] - 0.5, 0]) cube([0.4, 0.4, 0.4]); }
    }
    paint("wood") {     // timber sills on each roof, along the line of the sign
        translate([-0.5, Z_H, 0]) cube([U_STEP - 0.5, 1, 0.8]);
        translate([U_STEP + 0.4, Z_L, 0]) cube([SL - U_STEP + 0.6, 1, 0.8]);
    }
    paint("letters") linear_extrude(SD) letters2d();
    paint("herald") linear_extrude(0.4) difference() { herald2d(); herald_text2d(); }
    paint("letters") linear_extrude(0.7) intersection() { herald2d(); herald_text2d(); }
    paint("letters") linear_extrude(0.7) difference() { herald2d(); offset(delta = -0.5) herald2d(); }
    if (LAMPS) paint("lamps") translate([0, 0, SD]) linear_extrude(0.25) lampdots2d();
}
// on the building: local (u, v, w) -> world (x = SIGN_X + w, y = SIGN_Y0 + u, z = v); faces +x (west)
module sign_placed() translate([SIGN_X - 0.3, SIGN_Y0, 0]) multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) sign_local();
// for printing: flat, face up, the bottom of the sills on y = 0
module sign_half(h) {
    U_SPLIT = POSTS[4];
    lo = h == 0 ? -1 : U_SPLIT; hi = h == 0 ? U_SPLIT : SL + 2;
    translate([-lo + (h == 0 ? -1 : 0), -Z_L, 0]) intersection() {
        sign_local();
        translate([lo, 0, -1]) cube([hi - lo, 200, 10]);
    }
}

// ---- scene (render only): wood feeder poles, 100 kV H-frame, rails ----
module hframe() {
    for (s = [-1, 1]) translate([0, s * 6, 0]) paint("wood") cylinder(r = 0.55, h = 45);
    paint("wood") translate([-0.4, -9, 40]) cube([0.8, 18, 0.9]);
    paint("porcelain") for (i = [-1 : 1]) translate([0, i * 6.5, 37.5]) cylinder(r = 0.5, h = 2.5);
}
module scene() {
    translate([-22, HW / 2, 0]) hframe();
    for (x = [-30, 10, 50, 90, 130]) paint("wood") translate([x, TRACK_Y - 12, 0]) { cylinder(r = 0.5, h = 38);
        translate([-4, -0.25, 36]) cube([8, 0.5, 0.5]); }
    paint("rail") for (t = [0, 14]) for (s = [-1, 1]) translate([-120, TRACK_Y + t + s * 2.35 - 0.1, 0]) cube([330, 0.2, 0.5]);
}

// ---- assembly, scaling, tiling ----
module part_feet() {
    if (PART == "all")     { walls(); if (DEPOT_ROOF) { roof_ht(); roof_mg(); if (SIGN) sign_placed(); } details(); if (SCENE) scene();
                             if (INTERIOR) interior(); }
    if (PART == "walls")   walls();
    if (PART == "roof_ht") translate([0, 0, -(Z_H - RT)]) roof_ht();
    if (PART == "roof_mg") translate([0, 0, -(Z_L - RT)]) roof_mg();
    if (PART == "details") details_print();
    if (PART == "sign_l")  sign_half(0);
    if (PART == "sign_r")  sign_half(1);
}
module scaled() scale([S, S, S]) part_feet();
function bbox(p) = p == "walls" ? [[VX0 - 1, HY0 - 1], [HX0 + HL + 1, MY0 + MW + 4]]
                 : p == "roof_ht" ? [[HX0, HY0], [HX0 + HL, HY0 + HW]]
                 : p == "roof_mg" ? [[MX0, MY0], [MX0 + ML, MY0 + MW]]
                 : p == "details" ? [[0, 0], [20, 20]]
                 : p == "sign_l" ? [[-1, -1], [39.5, SIGN_TOP - Z_L + 1]]
                 : p == "sign_r" ? [[-1, -1], [SL - POSTS[4] + 3, SIGN_TOP - Z_L + 1]]
                 : [[-40, -10], [170, TRACK_Y + 20]];
BB = bbox(PART);
NX = ceil((BB[1][0] - BB[0][0]) * S / BED);
NY = ceil((BB[1][1] - BB[0][1]) * S / BED);
echo(str("TACOMA JCT SUBSTATION: PART ", PART, " at 1:", SCALE, " is ", round((BB[1][0] - BB[0][0]) * S), " x ",
         round((BB[1][1] - BB[0][1]) * S), " mm; ", NX, " x ", NY, " tiles of ", BED, " mm"));
if (TILE[0] < 0 || PART == "all") scaled();
else intersection() {
    scaled();
    translate([BB[0][0] * S + TILE[0] * BED, BB[0][1] * S + TILE[1] * BED, -1]) cube([BED, BED, 2000]);
}
