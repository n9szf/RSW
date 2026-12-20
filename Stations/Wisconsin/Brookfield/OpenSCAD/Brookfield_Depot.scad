// =====================================================================
//  MILWAUKEE ROAD - BROOKFIELD (BROOKFIELD JUNCTION), WIS. DEPOT, AS BUILT 1867
//  Milwaukee & St. Paul, at the junction of the Watertown line and the Milwaukee &
//  Mississippi (Waukesha) line.  STILL STANDS: moved about 350 ft in Nov 2021 to Brookfield
//  Rd and North Hills Dr; Coffeeville cafe since July 2023.  WHS property record 7770.
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from photos - NO PLAN EXISTS
//  (one-off Italianate depot, older than the standard plans; MPL search 10 Dec found none).
//  Not in the generator.  Modelled as built 1867 WITH THE CLOCK CUPOLA (Tom 10 Dec).
//
//  KNOWN (WHS record, tswrites.com "Sixteen Decades of Railroads" and its 1909 / 1935
//  photos, Galman 1973 colour photo):
//   - Frame, clapboard; rectangular plan with a centre bay on the north side, the bay's
//     four windows with their tops in line and a belt course across them.
//   - Gable roof, wide overhanging eaves on large open stick-style brackets.
//   - Tall narrow windows and doors with pedimented hoods.
//   - Clock cupola on the ridge toward one end: square box with a clock face, flared
//     pyramid roof and a spire (1909 "Birds-eye view" postcard; still there in 1935, removed
//     some time after 1939).  The clock's shape (round or octagonal) and number of faces are
//     not known.
//   - Big freight door in the street (east) gable end; two brick chimneys on the ridge (1973).
//  ESTIMATE (scaled from the 1973 photo taking the freight door as 6 ft wide, about +/- 2 ft):
//   - Width 24 ft (gable end about 25.5 ft over the trim), LENGTH 56 ft (NOT seen square-on -
//     a guess), eave 15 ft and ridge 25 ft above grade (roof about 9.4 in 12), eave and rake
//     overhang 3 ft, floor 2 ft.
//   - Bay 12 ft wide and 4 ft deep with its own low hip roof; every window and door position;
//     the town side; the cupola size (5 ft square box, 6 ft tall, spire to about 37 ft) and its
//     place on the ridge; chimney positions.
//   - The north (bay) side is put on the TRACK side.
//   - Colours: RSW default light gray body, dark gray trim (1867 colours unknown - the
//     tswrites article notes it may have been red early on and peeling paint showed crimson).
//  ERA (Tom 20 Dec 2026): 1867 as built (this file's default) or 1939, the last year the
//  cupola is known to be there.  Brookfield_Depot_1939.scad sets ERA = 1939 and includes this
//  file, so each era gets its own GLB.  1939 adds:
//   - Brick-paved platform all round the building (tswrites: a c.1907 photo shows the brick
//     loading area round the depot).  Widths ESTIMATE: 12 ft track side, 8 ft town side and ends.
//   - "BROOKFIELD" name boards high on both gable ends (the signs on its ends read Brookfield).
//     Board size and height ESTIMATE; dark board, letters not drawn.
//   - Colours: light gray body, dark gray trim - the RSW default, and what Jim Scribbins
//     remembered for the 1940s-50s, the nearest account to 1939.  1939 itself not seen.
//   - Shape otherwise the same as 1867 (cupola, bay, hoods, freight door, two chimneys).
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
ERA = 1867;                    // 1867 or 1939 (see above)
include <../../../_common/rsw_depot.scad>
FLOOR = 2.0;
WAIN  = 1.5;
L = 56;  W = 24;
EAVE = 15.0;  OV = 3.0;  RAKE = 3.0;  RISE = 0.78;  PL = EAVE + OV * RISE;
CX = 17;                       // cupola centre along the ridge (ESTIMATE)

MAIN = [0, L, 0, W, PL, RISE, 5, 0, 0];                  // roof drawn below (wide rake)
BAYB = [22, 12, W, 4, 12.6, 0.6, 0, 1.5, 0];             // north centre bay
BLKS = [MAIN, BAYB];
WINS = [  // [x, side, w, h, sill]
    [7, 1, 2.6, 7.5, 3.5], [16, 1, 2.6, 7.5, 3.5], [38, 1, 2.6, 7.5, 3.5], [51, 1, 2.6, 7.5, 3.5],
    [23.6, 1, 2.2, 7.0, 3.5, 1], [26.5, 1, 2.2, 7.0, 3.5, 1], [29.5, 1, 2.2, 7.0, 3.5, 1], [32.4, 1, 2.2, 7.0, 3.5, 1],
    [7, 0, 2.6, 7.5, 3.5], [16, 0, 2.6, 7.5, 3.5], [30, 0, 2.6, 7.5, 3.5], [38, 0, 2.6, 7.5, 3.5],
    [7, 2, 2.6, 7.5, 3.5], [17, 2, 2.6, 7.5, 3.5]
];
DOORS = [
    [11.5, 1, 3.2, 8.5, 0], [44, 1, 5.0, 8.5, 1],        // waiting room, baggage
    [23, 0, 3.2, 8.5, 0], [12, 3, 6.0, 8.0, 2]           // town-side door, east-end freight door
];
CHIMS = [[34, W / 2, 28.5], [38, W / 2, 28.5]];

// pedimented hood over an opening, drawn in the wall's own plane (u along the wall, v up)
module hood(w, head) paint("trim") translate([0, ft(head), 0]) {
    translate([-ft(w / 2 + 0.5), 0, 0]) cube([ft(w + 1.0), ft(0.3), ft(0.45)]);
    linear_extrude(ft(0.35)) polygon([[-ft(w / 2 + 0.6), ft(0.3)], [ft(w / 2 + 0.6), ft(0.3)], [0, ft(1.25)]]);
}
module hoods() {
    for (o = WINS)  if (o[5] == undef) on_face(BLKS[0], o[0], o[1]) hood(o[2], o[4] + o[3] + 0.3);
    for (o = DOORS) if (o[4] != 2) on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) hood(o[2], FLOOR + o[3] + 1.6);
}
// bay belt course across the window heads
module bay_belt() paint("trim") fbox(22 - 0.15, W, 3.5 + 7.0 + 0.3, 12.3, 4.15, 0.4);
// main gable roof with the wide rake, fascias and gable walls
module main_roof() {
    paint("roof") roof_solid(-RAKE, L + 2 * RAKE, -OV, W + 2 * OV, EAVE, RISE, 1);
    paint("trim") {
        fbox(-RAKE, -OV, EAVE - 0.6, L + 2 * RAKE, 0.4, 0.6);
        fbox(-RAKE, W + OV - 0.4, EAVE - 0.6, L + 2 * RAKE, 0.4, 0.6);
        fbox(-0.15, -0.15, EAVE - 1.0, L + 0.3, W + 0.3, 0.6);                  // frieze
    }
    gable_ends(0, L, 0, W, PL, RISE, 1, 0);
}
// big open stick brackets: under the eaves every 7 ft, and two under each rake
module stick_bracket(d, h) paint("trim") rotate([90, 0, 90]) linear_extrude(ft(0.35), center = true) {
    translate([0, 0]) square([ft(0.35), ft(h)]);                                  // post on the wall
    translate([0, ft(h - 0.35)]) square([ft(d), ft(0.35)]);                       // arm under the soffit
    hull() { translate([ft(0.15), ft(0.3)]) circle(ft(0.17), $fn = 8); translate([ft(d - 0.3), ft(h - 0.2)]) circle(ft(0.17), $fn = 8); }  // brace
}
module brackets() {
    so = EAVE - 0.6;  h = 2.8;
    for (x = [3 : 7 : L - 2], s = [0, 1]) if (!(s == 1 && x > 21 && x < 35))
        translate([ft(x), s ? ft(W) : 0, ft(so - h)]) rotate([0, 0, s ? 0 : 180]) stick_bracket(OV - 0.3, h);
    for (y = [3, W - 3], e = [0, 1])
        let (z = PL + RISE * min(y, W - y) - 0.7 - RISE * RAKE)
        translate([e ? ft(L) : 0, ft(y), ft(z - h)]) rotate([0, 0, e ? -90 : 90]) stick_bracket(RAKE - 0.3, h);
}
// clock cupola on the ridge
module cupola() {
    rz = PL + RISE * W / 2;                         // ridge height
    b = 5;  h = 6;  z0 = rz - 1.5;
    paint("walls") fbox(CX - b / 2, W / 2 - b / 2, z0, b, b, h + 1.5);
    paint("trim") {
        fbox(CX - b / 2 - 0.2, W / 2 - b / 2 - 0.2, z0 + 1.2, b + 0.4, b + 0.4, 0.3);              // base band
        fbox(CX - b / 2 - 0.3, W / 2 - b / 2 - 0.3, z0 + h + 1.2, b + 0.6, b + 0.6, 0.4);          // cornice
        for (sx = [-1, 1], sy = [-1, 1]) fbox(CX + sx * (b / 2 - 0.15) - 0.2, W / 2 + sy * (b / 2 - 0.15) - 0.2, z0 + 1.5, 0.4, 0.4, h - 0.3);   // corner boards
    }
    // clock faces on four sides (ESTIMATE): white dial, dark ring
    for (a = [0, 90, 180, 270]) translate([ft(CX), ft(W / 2), ft(z0 + 1.5 + h / 2)]) rotate([0, 0, a]) translate([ft(b / 2), 0, 0]) rotate([0, 90, 0]) {
        paint("trim") cylinder(r = ft(1.7), h = ft(0.12), $fn = 8);
        paint("glass") translate([0, 0, ft(0.05)]) cylinder(r = ft(1.45), h = ft(0.12), $fn = 32);
    }
    // flared pyramid roof and spire
    zr = z0 + h + 1.6;
    paint("roof") { hull() { fbox(CX - b / 2 - 1.0, W / 2 - b / 2 - 1.0, zr, b + 2.0, b + 2.0, 0.2); fbox(CX - b / 2 + 0.3, W / 2 - b / 2 + 0.3, zr + 0.8, b - 0.6, b - 0.6, 0.1); }
                    hull() { fbox(CX - b / 2 + 0.3, W / 2 - b / 2 + 0.3, zr + 0.8, b - 0.6, b - 0.6, 0.1); translate([ft(CX), ft(W / 2), ft(zr + 3.2)]) cube(ft(0.2), center = true); } }
    paint("trim") translate([ft(CX), ft(W / 2), ft(zr + 3.0)]) { cylinder(r = ft(0.12), h = ft(3.5), $fn = 8); translate([0, 0, ft(1.2)]) sphere(ft(0.35), $fn = 12); }
}

// 1939: brick platform all round (ESTIMATE widths), drawn as four strips clear of the walls
PT = 12;  PS = 8;  PE = 8;  PH = 0.6;
module brick_platform() paint("brick") {
    fbox(-PE, W, 0, L + 2 * PE, PT, PH);                  // track side (the bay stands on it)
    fbox(-PE, -PS, 0, L + 2 * PE, PS, PH);                // town side
    fbox(-PE, 0, 0, PE, W, PH);                           // west end
    fbox(L, 0, 0, PE, W, PH);                             // east end
}
// 1939: name boards high on both gable ends, above the frieze (ESTIMATE 12 x 1.4 ft)
module name_boards() paint("trim") {
    fbox(-0.45, W / 2 - 6, 15.3, 0.3, 12, 1.4);
    fbox(L + 0.15, W / 2 - 6, 15.3, 0.3, 12, 1.4);
}

translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = ERA >= 1939 ? 0 : [-8, L + 16, 12, 0.6]);
    if (ERA >= 1939) { brick_platform(); name_boards(); }
    main_roof();
    bay_belt();
    hoods();
    brackets();
    cupola();
}
