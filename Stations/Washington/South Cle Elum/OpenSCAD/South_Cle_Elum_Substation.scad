// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. SUBSTATION No. 24 (1917-1919)
//  Coast Division electrification: 100,000 V AC in, 3,000 V DC out to the trolley
//  through motor-generator sets.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (NRHP 03000305): one storey, L plan, 40 ft high; pressed brick in common bond,
//    corbel detailing, decorative recessed brick rounds in the EAST and WEST gable ends;
//    gabled roofs running perpendicular to each other; recessed bays with full-length
//    industrial steel multi-pane pivoting windows; a spur from the main line enters
//    through large wood doors on the WEST side; basement open to the generator room;
//    stands north of the main line; eight concrete transmission-tower footings, four
//    west and four east, 8 ft 4 in N-S and 18 ft 3 in E-W on centres.
//  ESTIMATE: every plan dimension (wing sizes and which wing is longer), wall and ridge
//    heights within the 40 ft overall, bay count and spacing, window size, roof pitch,
//    brick colour, the outdoor steel. Photos or the ICC valuation drawings should settle
//    these - TDQ.
//  Uses the shared depot builder ../../../_common/rsw_depot.scad for blocks, paint and
//  feet-to-mm (x along the track, x = 0 WEST, y = 0 north/town side, track +y south).
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  INTERIOR (nightly backfill 2026-12-16): DEPOT_INTERIOR = true (builder default) draws hollow brick walls
//    with the window and door openings cut, a concrete machine floor, two motor-generator sets on concrete
//    bases, a slate switchboard along the north wall, an overhead travelling crane on rails, three
//    transformers in the north wing and the spur rails running in through the west doors - ALL ESTIMATE
//    (no plan or interior photo seen). DEPOT_ROOF = false takes the roofs off to look in. Until this change
//    the walls were missing: block() draws solid walls only when DEPOT_INTERIOR = false.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#9A4B35";        // estimate: Pacific-coast red pressed brick
COL_TRIM  = "#4C4F4F";
COL_SASH  = "#3B3D3C";        // dark steel sash
COL_DOOR  = "#5B4128";

FLOOR = 2;                     // machine floor above grade (estimate)

// ---- estimated plan (feet) ----
// Generator room: ridge E-W, gables face east and west (the NRHP rounds are in these gables).
GX0 = 0;  GL = 96; GY0 = 0;  GW = 46; GPLATE = 26; GRISE = 0.6;   // ridge = 26 + 0.6*23 = 39.8 ft
// Transformer / switch wing: ridge N-S, off the north side at the east end.
TX0 = 56; TL = 40; TY0 = -34; TW = 34; TPLATE = 24; TRISE = 0.6;  // ridge = 24 + 0.6*20 = 36 ft

module pier_row(x0, l, y0, w, plate, side, n) {
    // brick piers proud of the wall between recessed window bays, on a long wall
    step = l / n;
    paint("brick") for (i = [0 : n]) {
        x = x0 + i * step;
        if (side == 1) fbox(x - 1, y0 + w, 0.5, 2, 0.8, plate - 0.5);
        else fbox(x - 1, y0 - 0.8, 0.5, 2, 0.8, plate - 0.5);
    }
}
// tall steel multi-pane window in a recessed bay, centred at x on a long wall
module tall_window(B, x, side, w = 9, h = 16, sill = 5) on_face(B, x, side) translate([-ft(w) / 2, ft(sill), 0]) {
    paint("glass") cube([ft(w), ft(h), ft(0.08)]);
    paint("sash") {
        for (i = [0 : 4]) translate([i * ft(w) / 4 - ft(0.08), 0, 0]) cube([ft(0.16), ft(h), ft(0.15)]);   // mullions
        for (j = [0 : 8]) translate([0, j * ft(h) / 8 - ft(0.08), 0]) cube([ft(w), ft(0.16), ft(0.15)]);   // muntins
    }
    paint("stone") translate([-ft(0.4), -ft(0.6), 0]) cube([ft(w + 0.8), ft(0.6), ft(0.4)]);           // concrete sill
}
// corbelled brick band under the eaves of a long wall
// (2026-12-16: rings round the walls instead of solid slabs, which floored over the interior)
module corbel(x0, l, y0, w, plate) paint("brick") for (k = [0 : 2]) difference() {
    fbox(x0 - 0.3 - k * 0.25, y0 - 0.3 - k * 0.25, plate - 2.2 + k * 0.6, l + 0.6 + k * 0.5, w + 0.6 + k * 0.5, 0.6);
    fbox(x0 + 0.5, y0 + 0.5, plate - 2.3 + k * 0.6, l - 1, w - 1, 0.8); }
// recessed brick round in a gable end (x-face side 2 west / 3 east)
module roundel(B, yc, side, z, r = 3) on_face(B, yc, side) paint("trim")
    translate([0, ft(z), -ft(0.05)]) difference() { cylinder(r = ft(r), h = ft(0.3), $fn = 40); cylinder(r = ft(r - 0.7), h = ft(0.5), $fn = 40); }

// Builder roof 1 runs the ridge along x (gables at the x ends). That is the generator room.
GENB = [GX0, GL, GY0, GW, GPLATE, GRISE, 1, 1.5, 2];
TRB  = [TX0, TL, TY0, TW, TPLATE, TRISE, 2, 1.5, 2];

block(GENB);
block(TRB);
corbel(GX0, GL, GY0, GW, GPLATE);
corbel(TX0, TL, TY0, TW, TPLATE);

// south (track) wall of the generator room: 8 recessed bays
pier_row(GX0, GL, GY0, GW, GPLATE, 1, 8);
for (i = [0 : 7]) tall_window(GENB, GX0 + (i + 0.5) * GL / 8, 1);
// north wall, west of the transformer wing: 4 bays
pier_row(GX0, TX0 - GX0, GY0, GW, GPLATE, 0, 4);
for (i = [0 : 3]) tall_window(GENB, GX0 + (i + 0.5) * (TX0 - GX0) / 4, 0);
// transformer wing: 3 bays on each long side (x faces), windows on the north gable
for (j = [0 : 2]) { tall_window(TRB, TY0 + (j + 0.5) * TW / 3, 2, 7, 14, 6); tall_window(TRB, TY0 + (j + 0.5) * TW / 3, 3, 7, 14, 6); }
tall_window(TRB, TX0 + TL / 2, 0, 12, 12, 8);

// east gable: two tall windows and the brick round
for (y = [GW * 0.3, GW * 0.7]) tall_window(GENB, y, 3, 8, 16, 5);
roundel(GENB, GW / 2, 3, GPLATE + 5.5);
// west gable: the big wood doors where the spur enters, and the brick round above
on_face(GENB, GW / 2, 2) translate([-ft(7), ft(0.5), 0]) {
    paint("doors") cube([ft(14), ft(18), ft(0.2)]);
    paint("trim") { for (k = [0 : 4]) translate([k * ft(3.5) - ft(0.1), 0, 0]) cube([ft(0.2), ft(18), ft(0.3)]);
                    translate([-ft(0.5), ft(18), 0]) cube([ft(15), ft(0.8), ft(0.4)]); }
}
roundel(GENB, GW / 2, 2, GPLATE + 5.5);

// spur track into the west doors (rails only, standard gauge 4 ft 8.5 in)
paint("trim") for (s = [-1, 1]) fbox(GX0 - 60, GW / 2 + s * 2.35 - 0.1, 0, 60 + 30, 0.2, 0.5);

// transmission-tower footings: four west and four east (8 ft 4 in N-S, 18 ft 3 in E-W centres)
module footings(xc) paint("foundation") for (i = [0, 1], j = [0, 1]) fbox(xc + i * 18.25 - 1.5, GW + 30 + j * 8.33 - 1.5, 0, 3, 3, 1.5);
footings(GX0 - 40);
footings(GX0 + GL + 15);

// ---- walls and interior (nightly buildings backfill 2026-12-16; every size ESTIMATE) ----
module cutw(B, x, side, w, h, sill) on_face(B, x, side) translate([-ft(w) / 2, ft(sill), -ft(WALL + 0.6)]) cube([ft(w), ft(h), ft(WALL + 1.2)]);
module sub_openings() {
    for (i = [0 : 7]) cutw(GENB, GX0 + (i + 0.5) * GL / 8, 1, 9, 16, 5);
    for (i = [0 : 3]) cutw(GENB, GX0 + (i + 0.5) * (TX0 - GX0) / 4, 0, 9, 16, 5);
    for (j = [0 : 2]) { cutw(TRB, TY0 + (j + 0.5) * TW / 3, 2, 7, 14, 6); cutw(TRB, TY0 + (j + 0.5) * TW / 3, 3, 7, 14, 6); }
    cutw(TRB, TX0 + TL / 2, 0, 12, 12, 8);
    for (y = [GW * 0.3, GW * 0.7]) cutw(GENB, y, 3, 8, 16, 5);
    cutw(GENB, GW / 2, 2, 14, 18, 0.5);
}
module mg_set(x, y) {                                     // motor-generator set on a concrete base, along x
    paint("foundation") fbox(x, y, FLOOR, 24, 8, 1.5);
    paint("trim") {
        translate([ft(x + 3), ft(y + 4), ft(FLOOR + 5.5)]) rotate([0, 90, 0]) cylinder(r = ft(3.6), h = ft(8), $fn = 32);   // synchronous motor
        for (k = [0, 1]) translate([ft(x + 12 + k * 6), ft(y + 4), ft(FLOOR + 5)]) rotate([0, 90, 0]) cylinder(r = ft(3), h = ft(5), $fn = 32);  // DC generators
        translate([ft(x + 1), ft(y + 4), ft(FLOOR + 5)]) rotate([0, 90, 0]) cylinder(r = ft(0.5), h = ft(22), $fn = 12);   // shaft
        for (k = [0 : 3]) fbox(x + 1.5 + k * 6.5, y + 2.5, FLOOR + 1.5, 1, 3, 3);                                        // pedestals
    }
}
if (DEPOT_INTERIOR) {
    difference() {
        union() { paint("brick") fbox(GX0, GY0, 0.5, GL, GW, GPLATE - 0.5); paint("brick") fbox(TX0, TY0, 0.5, TL, TW, TPLATE - 0.5); }
        for (b = [GENB, TRB]) fbox(b[0] + WALL, b[2] + WALL, FLOOR, b[1] - 2 * WALL, b[3] - 2 * WALL, b[4] - FLOOR - (DEPOT_ROOF ? 0.4 : -0.2));
        sub_openings();
    }
    paint("stone") { fbox(GX0 + WALL, GY0 + WALL, FLOOR - 0.05, GL - 2 * WALL, GW - 2 * WALL, 0.05);
                     fbox(TX0 + WALL, TY0 + WALL, FLOOR - 0.05, TL - 2 * WALL, TW - 2 * WALL, 0.05); }
    mg_set(34, 10); mg_set(34, 28);
    paint("stone") for (i = [0 : 9]) fbox(4 + i * 4.2, GY0 + WALL + 1.5, FLOOR, 4, 0.5, 8);          // slate switchboard panels
    paint("trim") for (i = [0 : 9]) fbox(5 + i * 4.2, GY0 + WALL + 2.0, FLOOR + 5.5, 2, 0.3, 1.2);   // meters and switch handles
    paint("trim") {                                                                                    // travelling crane
        for (y = [GY0 + WALL + 0.2, GY0 + GW - WALL - 1.2]) fbox(GX0 + WALL, y, GPLATE - 5, GL - 2 * WALL, 1, 1);
        fbox(46, GY0 + WALL + 0.2, GPLATE - 4, 2, GW - 2 * WALL - 0.4, 1.6);
        fbox(46.5, GW / 2 - 1, GPLATE - 6, 1, 2, 2);
    }
    for (j = [0 : 2]) paint("trim") {                                                                 // transformers in the north wing
        fbox(TX0 + 6 + j * 11, TY0 + 8, FLOOR, 7, 7, 10);
        for (k = [0 : 2]) fbox(TX0 + 6.8 + j * 11 + k * 2.3, TY0 + 9, FLOOR + 10, 0.6, 0.6, 2.5);       // bushings
    }
}
