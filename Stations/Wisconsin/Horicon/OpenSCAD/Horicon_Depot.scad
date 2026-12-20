// =====================================================================
//  MILWAUKEE ROAD - HORICON, WIS. PASSENGER STATION
//  HAND-BUILT 26 Nov 2026 - do not let the album generator overwrite this file.
//  Source: Album sheet 86, built 1914 (drawn Apr 10 1917).  Drawings are private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works.  Shape model, not cut into print sections yet.
//
//  KNOWN (from the sheet):
//   - 110 ft overall: building 86 ft 4 x 18 ft + open pavilion 24 ft at the east end, posts at its outer end.
//   - Waiting-room wing on the TOWN side: 18 ft wide, projects 14 ft, from 26 ft 6 to 44 ft 6
//     (from the west end), hipped roof meeting the main ridge.  Steps at the wing end and on the track side.
//   - Freight room at the west end (double doors both sides, strip window track side and west end).
//   - "Old building 42 ft" = the east part (about 44 ft to 86 ft); the west part is the 1914 addition.
//   - One continuous shingle hip roof over building and pavilion; lap siding over a vertical-board wainscot;
//     two chimneys on the ridge (about 25 ft and 68 ft); eave brackets.
//   - Door and window positions measured off the four elevations.
//  ESTIMATE: heights scaled from the drawing (eave about 12 ft, ridge about 19 ft, chimneys 22 ft),
//   roof pitch, window and door sizes, overhang.
//  COLOURS: from a 2015 colour photo (cream body, white trim, gray shingles) - ESTIMATE until the
//   road trip colour card.  Later changes NOT modelled: track-side glazed lean-to, ramp, the pavilion
//   partly closed in with siding (2015).
//  INSIDE (26 Nov): rooms, partitions, benches, stove, scale, ticket office from the floor plan; SHOW_ROOF = false lifts the roof off.
//  x = along the track from the WEST end, y = 0 town-side wall, track side +y, feet.
//  Built with the shared depot builder ../../../_common/rsw_depot.scad.  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// colours (2015 photo, ESTIMATE)
COL_BODY = "#E4DAB4";   // cream siding
COL_TRIM = "#F1EEE4";   // white trim
COL_ROOF = "#6A6A66";   // gray shingles
COL_SASH = "#F1EEE4";

FLOOR = 1.4;
WAIN  = 2.7;            // wainscot cap about 4 ft above grade

L     = 86.33;          // building length
W     = 18;             // building depth
PLATE = 13.2;           // wall plate (eave works out about 12 ft)
RISE  = 0.65;           // roof rise per foot (about 7.8 in 12)
OV    = 1.75;           // eave overhang
PAV   = 24;             // pavilion length

WX0 = 26.5; WL = 18; WD = 14;   // town-side wing

WINS = [ // town side, main wall
                   [82.3, 0, 3.4, 6.1, 4.4], [73.1, 0, 3.4, 6.1, 4.4], [66.9, 0, 2.4, 4.0, 6.1], [62.4, 0, 2.4, 4.0, 6.1],
                   [55.8, 0, 3.4, 6.1, 4.4], [47.4, 0, 3.4, 6.1, 4.4], [22.2, 0, 2.2, 2.2, 7.8],
                   // wing: town face, west side, east side
                   [30.0, 0, 3.4, 6.1, 4.4, 1], [-5.9, 2, 3.4, 6.1, 4.4, 1], [-6.3, 3, 3.4, 6.1, 4.4, 1],
                   // track side
                   [20.8, 1, 6.9, 1.8, 8.4], [29.3, 1, 3.4, 6.1, 4.4], [46.5, 1, 3.4, 6.1, 4.4], [55.4, 1, 3.4, 6.1, 4.4],
                   [63.9, 1, 3.4, 6.1, 4.4], [72.2, 1, 3.4, 6.1, 4.4], [81.1, 1, 3.4, 6.1, 4.4],
                   // west end strip window, east end window
                   [8.7, 2, 6.6, 1.8, 8.4], [13.2, 3, 3.4, 6.1, 4.4]];

DOORS = [[10.5, 0, 6, 8.5, 1], [10.5, 1, 6, 8.5, 1],                  // freight room
                   [39.6, 0, 3, 7.1, 0, 1],                                    // wing end
                   [39.2, 1, 3, 7.1, 0],                                       // track side
                   [4.5, 3, 3, 7.1, 0]];                                       // east end (under pavilion)

// big windows 3.4 x 6.1, sill 4.4; small toilet windows 2.4 x 4, sill 6.1
module horicon() {
    difference() {
    depot(blocks = [[0, L, 0, W, PLATE, RISE, 5, OV, 0],                       // 0 main body (roof drawn below)
                    [WX0, WL, -WD, WD + W / 2, PLATE, RISE, 5, OV, 0]],        // 1 wing (roof drawn below)
          wins  = WINS,
          doors = DOORS,
          chims = [[25, 9, 22.2], [68, 9, 22.2]],
          plat  = [-5, L + PAV + 10, 12, 0.8]);
        if (INTERIOR) cavity();
    }
    if (INTERIOR) interior();

    if (SHOW_ROOF) roofs();

    // pavilion: two posts at the outer end, beams round the open sides
    paint("trim") {
        for (y = [0.2, W - 1.7]) fbox(L + PAV - 1.7, y, 0, 1.5, 1.5, PLATE - 1);
        fbox(L, 0, PLATE - 1.6, PAV, 0.8, 1.6);
        fbox(L, W - 0.8, PLATE - 1.6, PAV, 0.8, 1.6);
        fbox(L + PAV - 0.8, 0, PLATE - 1.6, 0.8, W, 1.6);
    }
    paint("foundation") for (y = [0.2, W - 1.7]) fbox(L + PAV - 1.9, y - 0.2, 0, 1.9, 1.9, 1.2);   // post bases

    // steps: wing end (town side) and track side
    paint("foundation") { fbox(38.5, -WD - 1.5, 0, 6, 1.5, 0.9); fbox(37.6, W, 0, 5.2, 1.5, 0.9); }
}

// ---- roofs (lift off: set SHOW_ROOF = false to look inside) ---------------
module roofs() {
    // one hip roof over building and pavilion
    roof(0, L + PAV, 0, W, PLATE, RISE, 0, OV);
    // wing roof: hipped at the town end, ridge running back into the main ridge
    EAVE = PLATE - OV * RISE;  RIDGE = PLATE + RISE * W / 2;
    paint("roof") hull() {
        fbox(WX0 - OV, -WD - OV, EAVE, WL + 2 * OV, WD + OV + W / 2, 0.6);
        fbox(WX0 + WL / 2 - 0.05, -WD + WL / 2, RIDGE, 0.1, WD + W / 2 - WL / 2, 0.6);
    }
    paint("trim") {                                                               // wing fascia
        fbox(WX0 - OV, -WD - OV, EAVE - 0.6, WL + 2 * OV, 0.3, 0.6);
        for (x = [WX0 - OV, WX0 + WL + OV - 0.3]) fbox(x, -WD - OV, EAVE - 0.6, 0.3, WD + OV - 0.2, 0.6);
    }

}

// ---- inside, from the sheet 86 floor plan --------------------------------------
//  KNOWN: room layout, partitions, benches, coal bin, stove, freight scale, ticket office, toilets.
//  ESTIMATE: ceiling 11 ft, partition doorways, bench and counter sizes, inside colours
//  (floor and benches varnished wood, walls the body colour).
T  = 0.5;               // outside wall thickness
CEIL = 11;              // partition height (ceiling)
module cavity() {
    fbox(T, T, FLOOR, L - 2 * T, W - 2 * T, PLATE + 2);                          // main body
    fbox(WX0 + T, -WD + T, FLOOR, WL - 2 * T, WD + 1, PLATE + 2);                // wing, open into the body
    for (o = WINS) hole(o[0], o[1], o[2], o[4], o[3], o[5] == undef ? 0 : o[5]);
    for (o = DOORS) hole(o[0], o[1], o[2], FLOOR, o[3], o[5] == undef ? 0 : o[5]);
}
// see-through opening behind each window and door (the glass/door stays on the outside face)
module hole(c, side, w, z, h, bk) {
    B = bk == 1 ? [WX0, WL, -WD, WD + W / 2] : [0, L, 0, W];
    if (side == 0) fbox(c - w / 2, B[2] + 0.02, z, w, T + 0.3, h);
    if (side == 1) fbox(c - w / 2, B[2] + B[3] - T - 0.32, z, w, T + 0.3, h);
    if (side == 2) fbox(B[0] + 0.02, c - w / 2, z, T + 0.3, w, h);
    if (side == 3) fbox(B[0] + B[1] - T - 0.32, c - w / 2, z, T + 0.3, w, h);
}
module pwall(x0, y0, l, w) paint("walls") fbox(x0, y0, FLOOR, l, w, CEIL - FLOOR);
// bench: seat box with a back on one side ("n" town, "s" track, "w", "e", or "m" back-to-back along its length)
module bench(x0, x1, y0, y1, back) {
    paint("doors") {
        fbox(x0, y0, FLOOR, x1 - x0, y1 - y0, 1.5);
        if (back == "n") fbox(x0, y0, FLOOR, x1 - x0, 0.25, 3.2);
        if (back == "s") fbox(x0, y1 - 0.25, FLOOR, x1 - x0, 0.25, 3.2);
        if (back == "w") fbox(x0, y0, FLOOR, 0.25, y1 - y0, 3.2);
        if (back == "e") fbox(x1 - 0.25, y0, FLOOR, 0.25, y1 - y0, 3.2);
        if (back == "m") { if (x1 - x0 > y1 - y0) fbox(x0, (y0 + y1) / 2 - 0.12, FLOOR, x1 - x0, 0.25, 3.4);
                           else fbox((x0 + x1) / 2 - 0.12, y0, FLOOR, 0.25, y1 - y0, 3.4); }
    }
}
module interior() {
    paint("doors") {                                                             // wood floor
        fbox(T, T, FLOOR - 0.1, L - 2 * T, W - 2 * T, 0.12);
        fbox(WX0 + T, -WD + T, FLOOR - 0.1, WL - 2 * T, WD, 0.12);
    }
    // freight room / waiting room partition (wing west wall line), doorway near the track side
    pwall(26.2, T, 0.4, 12 - T);  pwall(26.2, 15.5, 0.4, W - T - 15.5);
    // coal bin in the freight room
    pwall(18, T, 0.4, 5);  pwall(18, 5.1, 6, 0.4);
    // toilets (women, men) on the town wall, opening onto the passage
    pwall(59.4, T, 0.4, 3.3);  pwall(69.4, T, 0.4, 3.3);  pwall(64.4, T, 0.4, 3.3);
    pwall(59.4, 3.4, 1.4, 0.4); pwall(63.0, 3.4, 2.8, 0.4); pwall(68.4, 3.4, 1.4, 0.4);
    // ticket office on the track side, counter window to the passage, door from the smoking room side
    pwall(59.4, 8.6, 10.4, 0.4);  pwall(59.4, 8.6, 0.4, W - T - 8.6);  pwall(69.4, 8.6, 0.4, 2);  pwall(69.4, 13.6, 0.4, W - T - 13.6);
    paint("doors") fbox(61.5, 9.0, FLOOR, 5, 1.6, 3.6);                         // ticket counter
    paint("glass") fbox(61.5, 8.6, FLOOR + 3.6, 5, 0.4, 3.4);                  // ticket window
    // freight room: platform scale and stove
    paint("roof") fbox(4.7, 4, FLOOR, 10.7, 9.4, 0.3);
    paint("roof") translate([ft(21.8), ft(8.7), 0]) cylinder(d = ft(2), h = ft(FLOOR + 2.8), $fn = 24);   // round stove
    // general waiting room benches
    bench(27.0, 28.7, -13.3, 11.5, "w");                                         // along the wing west wall
    bench(32.8, 37.6, -10.3, 13.5, "m");                                         // centre double row
    bench(42.0, 43.7, -10.0, -0.5, "e");                                         // wing east wall
    bench(44.8, 55.0, T, 2.2, "n");                                              // town wall
    bench(43.0, 55.6, 6.5, 10.5, "m");                                           // middle double row
    bench(47.0, 59.0, 15.8, W - T, "s");                                         // track wall
    // smoking room benches
    bench(74.6, 81.0, T, 2.1, "n");
    bench(75.3, 79.5, 6.0, 12.8, "m");
    bench(83.8, L - T, 6.7, 16.3, "e");
    bench(73.3, 81.2, 15.9, W - T, "s");
    bench(69.8, 71.4, 9.0, 13.4, "w");
}

INTERIOR  = true;       // hollow building with the rooms from the plan
SHOW_ROOF = true;       // false = roof off to look inside
horicon();
