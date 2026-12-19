// =====================================================================
//  MILWAUKEE ROAD - TAUNTON, WASH. SUBSTATION No. 21 (completed 1919)
//  Columbia River / Coast Division electrification, 9 miles west of Othello: the east end of
//  the Washington electrification. 100-115 kV AC in, 3,000 V DC out through two 2,000 kW
//  Westinghouse motor-generator sets (two 2,500 kVA indoor oil-cooled transformers).
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//
//  KNOWN
//   - Journal of Electricity, 1 Apr 1919 ("Railway Electrification in Washington"): the eight
//     Washington substations are brick, T-shaped, with tar-and-gravel roofs (flat except the two
//     in the heavy-snow region); "50 by 84 foot high-tension room in the rear" and "40 by 60 foot
//     room in front for the motor generator set". Transformers at Taunton are indoor type.
//   - Electric Railway Journal, 22 Jun 1918: lightning arresters on the roof of each building;
//     breakers worked from a gallery above the operating board; line enters through bushings.
//   - Google Earth (imagery 3/5/2026, 46.8033 N, 119.3452 W): the building stands just SOUTH of
//     the main line and Taunton siding. Two roofs: the larger rear (south) one runs further WEST;
//     the smaller front (north, track-side) one sits toward the EAST end. Proportions match
//     84 x 50 rear and 60 x 40 front.
//   - Photos (Andrew Filer, Flickr album "Taunton, Washington", 2009; Trainswesee, Flickr 2022;
//     Electric Crayon, Flickr 2021): orange-red common brick, brick pilasters, concrete coping
//     and sills; the rear high-tension room is taller, its long walls carry a shallow peaked
//     parapet, the line bushings stand on its WEST end; the front motor-generator room is lower,
//     4 upper windows on the track wall, peaked parapet on its east end; a one-storey brick
//     annex in the notch at the north-west; big wood doors in the east end; steel feeder
//     brackets on the track wall. The outdoor transformers and lattice steel seen today are
//     later utility work and are NOT modelled.
//  ESTIMATE (check against MPL / ICC valuation drawings - TDQ)
//   - Front room set 20 ft in from the west end of the rear room (from the satellite picture).
//   - Heights: rear room parapet 38 ft (peak 41), front room 27 ft (peak 29), annex 13 ft.
//   - Every window and door size and place, pilaster spacing, the south wall (no photo seen),
//     annex size, bushing and arrester count and places, feeder bracket shape, brick colour.
//
//  INTERIOR (nightly buildings 2026-12-18, Interior backfill list C): INTERIOR = true hollows the three
//   brick masses (1.3 ft walls) and cuts the window and door openings, with doorways between the rooms;
//   concrete floors. Motor-generator room: two 2,000 kW motor-generator sets on concrete bases (KNOWN: two
//   sets, Journal of Electricity 1919), slate operating board with the breaker gallery above it (ERJ 1918),
//   travelling crane on wall rails. High-tension room: the two indoor oil-cooled transformers (KNOWN) and a
//   row of oil-switch cells along the south wall. Annex: office desk, chair and stove. Sizes and places
//   of every interior part are ESTIMATE. DEPOT_ROOF = false leaves off the roof deck, the tar-and-gravel
//   roofs and the roof equipment so the rooms can be seen from above (viewer 'inside' model).
//
//  Uses ../../../_common/rsw_depot.scad for paint() / ft() / fbox() / on_face().
//  x = 0 at the WEST end, +x east along the track; y = 0 the SOUTH (back) wall, +y north to
//  the track (main line about 25 ft north of the front wall). z = 0 grade.
//  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

COL_BRICK = "#A65A3E";        // orange-red common brick (photos)
COL_TRIM  = "#B9B2A3";        // concrete coping, sills, lintels
COL_SASH  = "#3B3D3C";        // dark steel sash
COL_DOOR  = "#5B4128";        // wood doors
COL_ROOF  = "#3E3C3A";        // tar and gravel
// steel "#3A3C3E" and porcelain "#7A3B26" are written straight into PAINTS: OpenSCAD evaluates a
// re-assigned PAINTS where the include first sets it, before any new variable here exists.
PAINTS = [["brick", COL_BRICK], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["sash", COL_SASH], ["steel", "#3A3C3E"],
          ["porcelain", "#7A3B26"]];

// ---- plan (feet): [x0, len, y0, wid, parapet h, peak, ridge axis 0 = x / 1 = y] ----
HT  = [0, 84, 0, 50, 38, 3, 1];      // high-tension room (rear, south)
MG  = [20, 60, 50, 40, 27, 2, 0];    // motor-generator room (front, track side)
ANX = [3, 14, 50, 12, 13, 0, 0];     // one-storey annex in the north-west notch
PT  = 1.0;                           // parapet thickness
DECK = 1.5;                          // roof deck below the parapet top

function fb(B) = [B[0], B[1], B[2], B[3]];   // footprint for on_face()
INTERIOR = true;      // hollow walls, openings, machinery (18 Dec 2026)
TW = 1.3;             // brick wall thickness when INTERIOR
// openings [c, side, w, h, sill] - the same windows and doors as drawn below, cut when INTERIOR
HT_OPEN = concat([for (i = [0 : 3]) [10.5 + 21 * i, 0, 5, 9, 4]], [for (i = [0 : 3]) [10.5 + 21 * i, 0, 7, 8, 22]],
                 [[10, 1, 6, 8, 18]], [for (x = [35, 50, 65]) [x, 1, 6, 5, 29]],
                 [[14, 2, 8, 12, 0.3], [34, 2, 10, 6, 18], [11.5, 2, 3.5, 7, 28], [16.5, 2, 3.5, 7, 28],
                  [14, 3, 8, 12, 0.3], [34, 3, 10, 6, 18], [22.5, 3, 3.5, 7, 28], [27.5, 3, 3.5, 7, 28],
                  [50, 1, 8, 12, 1], [10, 1, 3.5, 7.5, 1]]);                    // doorways into the front room and the annex (ESTIMATE)
MG_OPEN = concat([for (i = [0 : 3]) [27.5 + 15 * i, 1, 8, 6, 16]], [[27.5, 1, 5, 8, 3], [57.5, 1, 5, 8, 3], [42.5, 1, 6, 10, 0.3], [72.5, 1, 6, 10, 0.3]],
                 [[60, 3, 8, 6, 16], [80, 3, 8, 6, 16], [70, 3, 10, 14, 0.3], [57, 3, 4, 9, 0.3], [83, 3, 4, 9, 0.3],
                  [76, 2, 8, 6, 16], [80, 2, 5, 8, 3], [50, 0, 8, 12, 1]]);
ANX_OPEN = [[10, 1, 4, 8, 0.3], [5.5, 1, 3, 5, 3], [56, 2, 3, 5, 3], [10, 0, 3.5, 7.5, 1]];
module cuts(B, L) for (o = L) on_face(fb(B), o[0], o[1]) translate([-ft(o[2]) / 2, ft(o[4]), -ft(2)]) cube([ft(o[2]), ft(o[3]), ft(4)]);
module ring(x0, y0, z, l, w, h, t = 0.6) difference() { fbox(x0, y0, z, l, w, h); fbox(x0 + t, y0 + t, z - 0.1, l - 2 * t, w - 2 * t, h + 0.2); }
function open_of(B) = B == HT ? HT_OPEN : B == MG ? MG_OPEN : ANX_OPEN;

// gable-shaped prism: ridge along x (ax 0) or y (ax 1), base at z0, rising 'rise'
module prism(x0, l, y0, w, z0, rise, ax) {
    if (ax == 0) translate([ft(x0), ft(y0), ft(z0)]) rotate([90, 0, 90])
        linear_extrude(ft(l)) polygon([[0, 0], [ft(w), 0], [ft(w / 2), ft(rise)]]);
    else translate([ft(x0), ft(y0 + w), ft(z0)]) rotate([90, 0, 0])
        linear_extrude(ft(w)) polygon([[0, 0], [ft(l), 0], [ft(l / 2), ft(rise)]]);
}
// sloped coping along a peaked parapet: hull of two small blocks
module slope_cap(xa, ya, za, xb, yb, zb, sx, sy) paint("trim")
    hull() { fbox(xa - sx / 2, ya - sy / 2, za, sx, sy, 0.4); fbox(xb - sx / 2, yb - sy / 2, zb, sx, sy, 0.4); }

module mass(B) {
    x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3]; h = B[4]; pk = B[5]; ax = B[6];
    paint("brick") {
        if (!INTERIOR) fbox(x0, y0, 0, l, w, h - DECK);                 // walls and deck as one solid
        else difference() {                                             // hollow walls (18 Dec 2026)
            fbox(x0, y0, 0, l, w, h - DECK);
            fbox(x0 + TW, y0 + TW, 1, l - 2 * TW, w - 2 * TW, DEPOT_ROOF ? h - DECK - 1.8 : h);
            cuts(B, open_of(B));
        }
        // parapets: flat on the walls parallel to the ridge, peaked (box + prism) on the walls across it
        if (ax == 0) { fbox(x0, y0, h - DECK, l, PT, DECK); fbox(x0, y0 + w - PT, h - DECK, l, PT, DECK);
                       for (xe = [x0, x0 + l - PT]) { fbox(xe, y0, h - DECK, PT, w, DECK); if (pk > 0) prism(xe, PT, y0, w, h, pk, 0); } }
        else         { fbox(x0, y0, h - DECK, PT, w, DECK); fbox(x0 + l - PT, y0, h - DECK, PT, w, DECK);
                       for (ye = [y0, y0 + w - PT]) { fbox(x0, ye, h - DECK, l, PT, DECK); if (pk > 0) prism(x0, l, ye, PT, h, pk, 1); } }
    }
    // tar-and-gravel roof, a shallow pitch inside the parapets
    if (DEPOT_ROOF) paint("roof") prism(x0 + PT, l - 2 * PT, y0 + PT, w - 2 * PT, h - DECK, pk > 0 ? pk : 0.3, ax);
    // concrete coping
    if (ax == 0) {
        paint("trim") { fbox(x0 - 0.2, y0 - 0.2, h, l + 0.4, PT + 0.4, 0.4); fbox(x0 - 0.2, y0 + w - PT - 0.2, h, l + 0.4, PT + 0.4, 0.4); }
        if (pk > 0) for (xe = [x0 + PT / 2, x0 + l - PT / 2]) {
            slope_cap(xe, y0, h, xe, y0 + w / 2, h + pk, PT + 0.4, 0.4);
            slope_cap(xe, y0 + w, h, xe, y0 + w / 2, h + pk, PT + 0.4, 0.4); }
        else paint("trim") for (xe = [x0, x0 + l - PT]) fbox(xe - 0.2, y0, h, PT + 0.4, w, 0.4);
    } else {
        paint("trim") { fbox(x0 - 0.2, y0 - 0.2, h, PT + 0.4, w + 0.4, 0.4); fbox(x0 + l - PT - 0.2, y0 - 0.2, h, PT + 0.4, w + 0.4, 0.4); }
        for (ye = [y0 + PT / 2, y0 + w - PT / 2]) {
            slope_cap(x0, ye, h, x0 + l / 2, ye, h + pk, 0.4, PT + 0.4);
            slope_cap(x0 + l, ye, h, x0 + l / 2, ye, h + pk, 0.4, PT + 0.4); }
    }
    // concrete water table and a corbelled brick belt 3 ft under the parapet top
    // (rings since 18 Dec 2026, so they do not floor over the hollow rooms)
    paint("foundation") ring(x0 - 0.25, y0 - 0.25, 0, l + 0.5, w + 0.5, 2, 0.6);
    paint("brick") ring(x0 - 0.3, y0 - 0.3, h - 4, l + 0.6, w + 0.6, 0.7, 0.7);
    if (INTERIOR) paint("foundation") fbox(x0 + TW, y0 + TW, 0, l - 2 * TW, w - 2 * TW, 1);   // concrete floor
}

// pilasters (2 ft wide, 0.5 ft proud) along one wall; side as on_face; list of positions
module pilasters(B, list, side, top) paint("brick") for (p = list) on_face(fb(B), p, side)
    translate([-ft(1), ft(2), 0]) cube([ft(2), ft(top - 2 - 4), ft(0.5)]);

// steel multi-pane window with concrete sill and lintel, centred at c on a wall
module win(B, c, side, w, h, sill, nx = 4, ny = 3) on_face(fb(B), c, side) translate([-ft(w) / 2, ft(sill), 0]) {
    paint("glass") cube([ft(w), ft(h), ft(0.08)]);
    paint("sash") {
        for (i = [0 : nx]) translate([i * ft(w) / nx - ft(0.08), 0, 0]) cube([ft(0.16), ft(h), ft(0.15)]);
        for (j = [0 : ny]) translate([0, j * ft(h) / ny - ft(0.08), 0]) cube([ft(w), ft(0.16), ft(0.15)]);
    }
    paint("trim") { translate([-ft(0.4), -ft(0.5), 0]) cube([ft(w + 0.8), ft(0.5), ft(0.35)]);     // sill
                    translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.7), ft(0.2)]); }      // lintel
}
// wood plank door (single leaf, or pair when w > 7)
module door(B, c, side, w, h) on_face(fb(B), c, side) translate([-ft(w) / 2, ft(0.3), 0]) {
    paint("doors") cube([ft(w), ft(h), ft(0.15)]);
    paint("sash") {
        for (k = [0 : (w > 7 ? 2 : 1)]) translate([k * ft(w) / (w > 7 ? 2 : 1) - ft(0.1), 0, 0]) cube([ft(0.2), ft(h), ft(0.25)]);
        for (z = [0.5, h / 2, h - 0.5]) translate([0, ft(z) - ft(0.1), 0]) cube([ft(w), ft(0.2), ft(0.25)]);
    }
    paint("trim") translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.7), ft(0.2)]);
}

// ---------------- the building ----------------
mass(HT); mass(MG); mass(ANX);

// rear high-tension room
pilasters(HT, [1, 21, 42, 63, 83], 0, HT[4]);                    // south wall, 4 bays (no photo: estimate)
for (i = [0 : 3]) { win(HT, 10.5 + 21 * i, 0, 5, 9, 4, 3, 4); win(HT, 10.5 + 21 * i, 0, 7, 8, 22, 4, 4); }
pilasters(HT, [1, 19], 1, HT[4]);                                 // exposed north wall west of the front room
win(HT, 10, 1, 6, 8, 18, 3, 4);
for (x = [35, 50, 65]) win(HT, x, 1, 6, 5, 29, 4, 2);            // clerestory above the front-room roof
// west end: line entrance - door low, big window, paired windows high (Filer 2009)
door(HT, 14, 2, 8, 12);
win(HT, 34, 2, 10, 6, 18, 5, 3);
for (y = [11.5, 16.5]) win(HT, y, 2, 3.5, 7, 28, 2, 4);
// east end: same pattern (Electric Crayon 2021)
door(HT, 14, 3, 8, 12);
win(HT, 34, 3, 10, 6, 18, 5, 3);
for (y = [22.5, 27.5]) win(HT, y, 3, 3.5, 7, 28, 2, 4);

// front motor-generator room
pilasters(MG, [21, 35, 50, 65, 79], 1, MG[4]);                   // track wall, 4 bays
for (i = [0 : 3]) win(MG, 27.5 + 15 * i, 1, 8, 6, 16, 4, 3);     // upper windows (photos: 4)
for (x = [27.5, 57.5]) win(MG, x, 1, 5, 8, 3, 3, 4);
for (x = [42.5, 72.5]) door(MG, x, 1, 6, 10);
// east end: two upper windows, centre equipment door, two side doors
for (y = [60, 80]) win(MG, y, 3, 8, 6, 16, 4, 3);
door(MG, 70, 3, 10, 14);
for (y = [57, 83]) door(MG, y, 3, 4, 9);
// west end, beside the annex
win(MG, 76, 2, 8, 6, 16, 4, 3);
win(MG, 80, 2, 5, 8, 3, 3, 4);

// annex
door(ANX, 10, 1, 4, 8);
win(ANX, 5.5, 1, 3, 5, 3, 2, 3);
win(ANX, 56, 2, 3, 5, 3, 2, 3);

// ---- roof equipment ----
// 100 kV line bushings at the west end of the high-tension roof (two 3-phase circuits looping in)
module bushing(x, y, z) {
    paint("steel") fbox(x - 0.8, y - 0.8, z, 1.6, 1.6, 1);
    paint("porcelain") translate([ft(x), ft(y), ft(z + 1)]) {
        cylinder(r = ft(0.45), h = ft(6), $fn = 16);
        for (k = [0 : 7]) translate([0, 0, ft(0.5 + k * 0.7)]) cylinder(r = ft(0.85), h = ft(0.25), $fn = 16);
    }
}
if (DEPOT_ROOF) for (y = [10, 16, 22, 28, 34, 40]) bushing(4, y, HT[4] - DECK);
// electrolytic lightning arresters (ERJ 1918: on the roof of each substation)
if (DEPOT_ROOF) paint("steel") for (y = [19, 25, 31]) translate([ft(13), ft(y), ft(HT[4] - DECK)]) {
    cylinder(r = ft(1.4), h = ft(4.5), $fn = 20);
    translate([0, 0, ft(4.5)]) cylinder(r1 = ft(1.4), r2 = ft(0.3), h = ft(1), $fn = 20);
}
// 3,000 V DC feeder outlet brackets on the track wall of the front room
module feeder(x) {
    paint("steel") {
        fbox(x - 0.25, MG[2] + MG[3], 20, 0.5, 5, 0.5);                       // arm
        hull() { fbox(x - 0.2, MG[2] + MG[3], 16, 0.4, 0.4, 0.4); fbox(x - 0.2, MG[2] + MG[3] + 4.5, 20, 0.4, 0.4, 0.4); }   // brace
    }
    paint("porcelain") translate([ft(x), ft(MG[2] + MG[3] + 4.5), ft(20.5)]) cylinder(r = ft(0.5), h = ft(1.2), $fn = 14);
}
feeder(32); feeder(68);

// ---- interior (INTERIOR = true; 18 Dec 2026, all sizes and places ESTIMATE) ----
module mg_set(x, y) {                       // motor-generator set along x: motor, two generators, exciter, bedplate
    paint("foundation") fbox(x - 1, y - 1, 1, 26, 8, 1.5);
    paint("steel") { fbox(x, y, 2.5, 24, 6, 0.6);
        for (c = [[3, 3.4], [10, 3.0], [17, 3.0], [22.5, 1.6]]) translate([ft(x + c[0]), ft(y + 3), ft(3.1 + c[1])]) rotate([0, 90, 0])
            cylinder(r = ft(c[1]), h = ft(c[0] == 22.5 ? 2 : 5.5), center = true, $fn = 28);
        for (k = [0 : 4]) fbox(x + 1 + k * 5.5, y + 2.4, 3.1, 0.8, 1.2, 3);   // pedestals
    }
}
if (INTERIOR) {
    // motor-generator room (front): two sets, slate operating board on the west wall with the breaker gallery over it
    mg_set(MG[0] + 22, MG[2] + 8); mg_set(MG[0] + 22, MG[2] + 24);
    paint("sash") fbox(MG[0] + TW + 0.2, MG[2] + 8, 1, 1, 24, 8);                           // slate board
    paint("steel") { fbox(MG[0] + TW, MG[2] + 6, 12, 5, 28, 0.4);                            // gallery floor
        for (y = [MG[2] + 6, MG[2] + 34]) fbox(MG[0] + TW + 4.6, y - 0.2, 12.4, 0.2, 0.2, 3.5); // rail posts
        fbox(MG[0] + TW + 4.6, MG[2] + 6, 15.7, 0.2, 28, 0.2);
        for (y = [MG[2] + TW, MG[3] + MG[2] - TW - 1]) fbox(MG[0] + TW, y, 21, MG[1] - 2 * TW, 1, 1);   // crane rails
        fbox(MG[0] + 40, MG[2] + TW, 22, 1.6, MG[3] - 2 * TW, 1.6);                            // crane bridge
        fbox(MG[0] + 39.5, MG[2] + 18, 20.6, 2.6, 3, 1.4); }                                    // trolley
    // high-tension room (rear): two indoor oil-cooled transformers, oil-switch cells on the south wall
    for (x = [30, 48]) { paint("foundation") fbox(x - 1, 16, 1, 12, 12, 1);
        paint("steel") { translate([ft(x + 5), ft(22), ft(2)]) cylinder(r = ft(4.5), h = ft(13), $fn = 32);
            translate([ft(x + 5), ft(22), ft(15)]) cylinder(r1 = ft(4.5), r2 = ft(3.5), h = ft(1.5), $fn = 32); }
        paint("porcelain") for (a = [0 : 2]) translate([ft(x + 3 + a * 2), ft(22), ft(16.5)]) cylinder(r = ft(0.35), h = ft(2.5), $fn = 12); }
    paint("brick") for (i = [0 : 7]) fbox(8 + i * 9, TW, 1, 0.6, 5, 10);                          // cell walls
    paint("steel") for (i = [0 : 6]) fbox(9.5 + i * 9, TW + 0.5, 3, 6, 3, 5);                    // oil switches
    // annex: office
    paint("doors") { fbox(ANX[0] + 2, ANX[2] + 6, 1, 5, 2.5, 2.6); fbox(ANX[0] + 3.5, ANX[2] + 3.6, 1, 1.5, 1.5, 1.6); }
    paint("steel") translate([ft(ANX[0] + 11), ft(ANX[2] + 4), ft(1)]) cylinder(r = ft(0.9), h = ft(3), $fn = 16);
}
