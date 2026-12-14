// =====================================================================
//  MILWAUKEE ROAD - FOX LAKE, WIS. DEPOT (built 1884, enlarged 1919)
//  Chicago, Milwaukee & St. Paul, Portage - Horicon line (Randolph - Fox Lake - Beaver Dam).
//  STILL STANDS: Fox Lake Historical Society museum, 211 E. Cordelia St. at S. College Ave.
//  National Register 1978 (78000093), WHS AHI 15144.
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from photos - not cut into
//  print sections.  Not in the generator (do not let make_depots.py overwrite it).
//
//  NO PLAN: Fox Lake is not in the 1919 Album of Depot Plans index (checked page 3, 10 Dec).
//  Everything is scaled from the Oct 2026 track-side photo (square on), taking the
//  track-side passenger door as 7 ft high (about 15.3 px per ft on the 1400 px copy).
//  Photos: RSW / reference / Station photos web / Fox Lake (index.csv).
//
//  MODELLED AS 1919 AND LATER (Tom 10 Dec): 1884 frame depot plus the 1919 work -
//  the railroad "expanded the depot on the north and east" (lower freight wing, modelled)
//  and added the south-facing Craftsman porte-cochere on Tuscan/Doric columns.
//
//  KNOWN (photos and the WHS / NRHP / SAH Archipedia descriptions):
//   - One storey, balloon frame, drop siding; gable roof, ridge along the track.
//   - Track side: projecting operator's bay under a cross gable with stick-work
//     (king-post) truss and jigsaw-cut brackets; paired tall windows in the bay.
//   - Street (south) gable end also has a stick-work truss; two chimneys.
//   - Lower gabled freight wing at the north end, attic window in its end gable.
//   - Porte-cochere at the street end: flat roof, exposed doubled beams and rafters,
//     four columns on brick piers.
//   - Transomed door and windows with moulded lintels.
//  ESTIMATE (scaled from one photo, about +/- 1 ft, or guessed):
//   - Main 34.8 x 22 ft, freight wing 17.8 x 22 ft (52.6 ft overall).  WIDTH IS A GUESS
//     (no end-on measurement); same width assumed for the wing.
//   - Main eave 14.3 ft above the platform (fascia), wing eave 10.8 ft; roof slope 7.2 in 12;
//     cross gable 8.4 in 12, eave 14.8 ft; bay 12.6 ft wide, 3 ft deep.
//   - Window and door positions on the track side from the photo; window sizes +/- 0.3 ft.
//   - Street end openings, the whole town side, the far end below the gable: GUESSED.
//   - Porte-cochere 24 x 30 ft, columns, beam and rafter sizes; chimney heights.
//   - Floor 1.3 ft above the platform.
//   - Colours: RSW default light gray body, dark gray trim.  Today's blue-gray / white /
//     red metal roof is a museum repaint (not used).
//   - Modern items left off: display case under the window, sign boards, window boxes,
//     brown shed at the freight end, the short piece of museum track.
//
//  INTERIOR (10 Dec 2026, Tom asked): BEST GUESS - no plan. Rooms from the usual small
//  C.M.&St.P. combination depot of the 1880s and the NRHP list (office, waiting room,
//  storage): general waiting room at the street end (under the porte-cochere), agent's
//  office with the track bay (telegraph table in the bay, ticket window to the waiting
//  room), baggage and express room with the track door, 1919 freight room in the wing.
//  Fittings styled like the Waukesha interior: beadboard walls and ceilings, plank floors,
//  coal stoves under the two flues, benches, counter, safe, platform scales.
//  Switches: INTERIOR (rooms and fittings), CUTAWAY (cut the roof off over the rooms).
//
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.  Data below is measured from the street
//  (south) end; the model is mirrored so the track side reads like the photo
//  (porte-cochere on the left, freight wing on the right).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_INTERIOR = false;   // this station draws its own interior (builder interiors added 13 Dec 2026)
FLOOR = 1.3;    // ESTIMATE floor above the platform (door sill in the photo)
WAIN  = -0.8;   // no belt course in the photos: put the belt on the water table
INTERIOR = true;   // best-guess rooms and fittings (no plan)
CUTAWAY  = false;  // true: cut the roof and ceilings away over the rooms to look inside

PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH],
          // interior (best guess)
          ["wainscot", "#8A5A32"], ["floor", "#A88456"], ["ceiling", "#9C7446"], ["oak", "#7E5230"],
          ["iron", "#2B2B2B"], ["brass", "#B8923A"], ["crate", "#B89A6A"]];

W     = 22;     // ESTIMATE width (main and wing)
L1    = 34.8;   // main block, street end to the wing
L2    = 17.8;   // 1919 freight wing
LT    = L1 + L2;
RISE  = 0.6;    // ESTIMATE about 7.2 in 12
OV    = 1.5;    // ESTIMATE eave overhang
PL1   = 15.8;   // plate, main (fascia bottom 14.3)
PL2   = 12.3;   // plate, wing (fascia bottom 10.8)
BX0   = 10.6;  BL = 12.6;  BD = 3.0;    // operator's bay
BRISE = 0.7;   BOV = 2.5;  BPL = 17.15; // cross gable (fascia bottom 14.8)

MAIN = [0,   L1, 0,     W,          PL1, RISE,  1, OV,  0];
BAYB = [BX0, BL, W / 2, W / 2 + BD, BPL, BRISE, 2, BOV, 0];   // runs back into the main roof
FRT  = [L1,  L2, 0,     W,          PL2, RISE,  1, OV,  0];

// stick-work gable truss in a wall's own plane: u along the wall (centred), v up from the tie
module gable_truss(hw, apex) {
    t = 0.45;
    paint("trim") linear_extrude(ft(0.35)) {
        translate([-ft(hw), 0]) square([ft(2 * hw), ft(t)]);                         // tie beam
        translate([-ft(t / 2), 0]) square([ft(t), ft(apex)]);                           // king post
        for (s = [-1, 1]) {
            hull() { translate([0, ft(apex * 0.45)]) circle(ft(t / 2), $fn = 8);       // fan struts
                     translate([ft(s * hw * 0.62), ft(apex * 0.38)]) circle(ft(t / 2), $fn = 8); }
            hull() { translate([0, ft(apex * 0.45)]) circle(ft(t / 2), $fn = 8);
                     translate([ft(s * hw * 0.3), ft(apex * 0.72)]) circle(ft(t / 2), $fn = 8); }
            hull() { translate([ft(s * (hw + 0.3)), ft(-0.4)]) circle(ft(0.3), $fn = 8); // bargeboards
                     translate([0, ft(apex + 0.25)]) circle(ft(0.3), $fn = 8); }
            translate([ft(s * hw) - ft(0.25), ft(-1.4)]) square([ft(0.5), ft(1.6)]);    // drop at each end
        }
    }
}

// 1919 porte-cochere at the street end (x < 0 before the mirror)
module porte_cochere() {
    cx = [-22.5, -3.5];  cy = [-2.5, 24.5];
    RX0 = -25;  RX1 = -0.6;  RY0 = -4;  RY1 = 26;
    paint("brick") for (x = cx, y = cy) fbox(x - 1, y - 1, 0, 2, 2, 3);
    paint("trim") for (x = cx, y = cy) {
        fbox(x - 0.8, y - 0.8, 3, 1.6, 1.6, 0.4);                                // base
        translate([ft(x), ft(y), ft(3.4)]) cylinder(h = ft(8.5), d1 = ft(1.3), d2 = ft(1.1), $fn = 24);
        fbox(x - 0.8, y - 0.8, 11.9, 1.6, 1.6, 0.4);                             // capital
    }
    paint("trim") {
        for (y = cy, k = [-0.45, 0.15]) fbox(RX0, y + k, 12.3, RX1 - RX0, 0.3, 1.2);      // doubled beams along the track
        for (x = cx, k = [-0.45, 0.15]) fbox(x + k, RY0, 13.5, 0.3, RY1 - RY0, 0.9);      // doubled cross beams
        for (x = [RX0 + 0.5 : 2 : RX1 - 0.3]) fbox(x, RY0 - 0.3, 14.4, 0.3, RY1 - RY0 + 0.6, 0.6); // exposed rafters
        fbox(RX0 - 0.3, RY0 - 0.3, 15.0, RX1 - RX0 + 0.3, RY1 - RY0 + 0.6, 0.35);         // flat roof deck
    }
    paint("roof") fbox(RX0 - 0.2, RY0 - 0.2, 15.35, RX1 - RX0 + 0.2, RY1 - RY0 + 0.4, 0.15);
}

BLKS = [MAIN, BAYB, FRT];
WINS = [
    // ---- track side, from the photo ----
    [2.3, 1, 2.9, 3.6, 7.8],                       // high window, street end
    [8.0, 1, 3.2, 2.5, 9.0],                       // small high window
    [6.0, 1, 6.9, 2.9, 4.1],                       // low wide window (a display case today) - ESTIMATE as a window
    [15.5, 1, 3.1, 7.0, 4.5, 1], [18.9, 1, 3.1, 7.0, 4.5, 1],   // paired bay windows
    [31.0, 1, 2.8, 6.4, 4.3],                      // baggage room
    [39.4, 1, 2.6, 6.5, 3.5, 2], [46.2, 1, 2.6, 6.5, 3.5, 2],   // freight wing
    // narrow windows in the bay sides - ESTIMATE
    [W + 1.6, 2, 1.2, 6.5, 4.5, 1], [W + 1.6, 3, 1.2, 6.5, 4.5, 1],
    // ---- street (south) end - ESTIMATE ----
    [4.0, 2, 2.8, 6.4, 4.3], [18.0, 2, 2.8, 6.4, 4.3],
    // ---- town side - ESTIMATE, not seen ----
    [3.0, 0, 2.8, 6.4, 4.3], [8.0, 0, 2.8, 6.4, 4.3], [20.0, 0, 2.8, 6.4, 4.3], [30.0, 0, 2.8, 6.4, 4.3],
    [48.5, 0, 2.6, 6.5, 3.5, 2],
    // ---- freight-wing end: attic window in the gable (photo); nothing below seen ----
    [W / 2, 3, 2.2, 1.8, 13.2, 2]
];
DOORS = [
    [25.4, 1, 2.9, 7.0, 0],          // track-side door, baggage room (photo)
    [11.0, 2, 3.0, 7.0, 0],          // street-end door into the waiting room - ESTIMATE
    [43.7, 0, 6.0, 7.5, 2, 2]        // freight door, town side of the wing - ESTIMATE
];
CHIMS = [[15.3, 7.0, 24.5], [19.8, 15.0, 24.5]];

module shell() {
    depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-27, LT + 33, 13, 0.3]);
    // stick-work trusses: street gable (tie at the plate) and the bay's cross gable
    on_face(MAIN, W / 2, 2) translate([0, ft(PL1), 0]) gable_truss(W / 2 - 0.6, RISE * (W / 2) - 1.0);
    on_face(BAYB, BX0 + BL / 2, 1) translate([0, ft(16.9), 0]) gable_truss(4.6, 3.9);
    // jigsaw brackets under the cross-gable eaves at the bay's front corners
    let (soffit = BPL - BOV * BRISE - 0.6) paint("trim")
        for (y = [W + 0.6, W + BD - 0.4], s = [0, 1])
            translate([ft(s ? BX0 + BL : BX0), ft(y), ft(soffit - 1.6)]) rotate([0, 0, s ? -90 : 90]) bracket(BOV * 0.8, 1.6);
    porte_cochere();
}

// =====================================================================
//  INTERIOR - BEST GUESS (see header).  Frame walls 0.5 ft, partitions 0.4 ft.
// =====================================================================
TW = 0.5;  PW = 0.4;
C1 = 13.0;                 // ceiling, main and bay (plate 15.8)
C2 = 11.3;                 // ceiling, freight wing (plate 12.3)
XP1 = BX0;  XP2 = BX0 + BL; // partitions line up with the bay sides
// rooms: [x0, x1, y0, y1, floor, ceiling]
R_WAIT = [TW, XP1 - PW / 2, TW, W - TW, FLOOR, C1];
R_OFF  = [XP1 + PW / 2, XP2 - PW / 2, TW, W - TW, FLOOR, C1];
R_BAY  = [BX0 + TW, BX0 + BL - TW, W - TW - 0.1, W + BD - TW, FLOOR, C1];
R_BAG  = [XP2 + PW / 2, L1 - TW, TW, W - TW, FLOOR, C1];
R_FRT  = [L1 + TW, LT - TW, TW, W - TW, FLOOR, C2];
ROOMS = [R_WAIT, R_OFF, R_BAY, R_BAG, R_FRT];
// openings between rooms: [x0, x1, y0, y1, z0, z1]
INNER = [[XP1 - 0.3, XP1 + 0.3, 3.5, 6.3, FLOOR, FLOOR + 7],           // waiting room - office door
         [XP1 - 0.3, XP1 + 0.3, 12.5, 15.0, FLOOR + 3.3, FLOOR + 5.8],  // ticket window
         [XP2 - 0.3, XP2 + 0.3, 3.5, 6.3, FLOOR, FLOOR + 7],           // office - baggage room door
         [L1 - TW - 0.1, L1 + TW + 0.1, 8.0, 14.0, FLOOR, FLOOR + 8],    // baggage room - freight room
         [BX0 + TW, BX0 + BL - TW, W - TW - 0.2, W + 0.1, FLOOR, C1]];   // office - bay
module rbox(r, g = 0) translate([ft(r[0] - g), ft(r[2] - g), ft(r[4])]) cube([ft(r[1] - r[0] + 2 * g), ft(r[3] - r[2] + 2 * g), ft(r[5] - r[4])]);
module room_voids() for (r = ROOMS) rbox(CUTAWAY ? [r[0], r[1], r[2], r[3], r[4], 30] : r);
module cut_box(w, z0, h) translate([-ft(w / 2), ft(z0), -ft(1.6)]) cube([ft(w), ft(h), ft(1.62)]);
module all_cuts() {
    for (o = WINS)  on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) cut_box(o[2], o[4], o[3]);
    for (o = DOORS) on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) cut_box(o[2], FLOOR, o[3] + (o[4] == 2 ? 0 : 1.3));
    for (c = INNER) rbox(c);
}
// beadboard on every wall and ceiling, plank floor, chair rail
module lining(r) {
    difference() {
        paint("wainscot") difference() { rbox(r); rbox([r[0], r[1], r[2], r[3], r[4] - 1, r[5] + 1], -0.06); }
        all_cuts();
    }
    paint("wainscot") difference() {
        rbox([r[0], r[1], r[2], r[3], r[4] + 3.3, r[4] + 3.5]); rbox([r[0], r[1], r[2], r[3], r[4] - 1, r[5] + 1], -0.14); all_cuts(); }
    paint("floor") rbox([r[0], r[1], r[2], r[3], r[4], r[4] + 0.06]);
    if (!CUTAWAY) paint("ceiling") rbox([r[0], r[1], r[2], r[3], r[5] - 0.08, r[5]]);
}
// ---- fittings (ESTIMATE) ----
module bench(x0, len, y, s) paint("oak") translate([ft(x0), ft(y), ft(FLOOR)]) mirror([0, s > 0 ? 0 : 1, 0]) {
    for (x = [0, len - 0.2]) cube([ft(0.2), ft(1.6), ft(1.45)]);
    translate([0, 0, ft(1.35)]) cube([ft(len), ft(1.6), ft(0.12)]);
    cube([ft(len), ft(0.12), ft(3.0)]);
    translate([0, ft(1.45), ft(0.2)]) cube([ft(len), ft(0.1), ft(1.15)]);
}
module bench_y(y0, len, x, s) translate([ft(x), ft(y0), 0]) rotate([0, 0, 90]) bench(0, len, 0, -s);
module stove(x, y, ceil) {
    paint("iron") translate([ft(x), ft(y), ft(FLOOR)]) {
        translate([-ft(1), -ft(1), 0]) cube([ft(2), ft(2), ft(0.8)]);
        cylinder(r = ft(0.8), h = ft(3.6), $fn = 24);
        translate([0, 0, ft(3.6)]) sphere(r = ft(0.8), $fn = 24);
        cylinder(r = ft(0.25), h = ft(ceil - FLOOR), $fn = 12);         // pipe up to the flue
    }
    paint("brass") translate([ft(x), ft(y), ft(FLOOR + 2.4)]) cylinder(r = ft(0.88), h = ft(0.15), $fn = 24);
    paint("iron") translate([ft(x - 1.4), ft(y - 1.4), ft(FLOOR)]) cube([ft(2.8), ft(2.8), ft(0.03)]);   // stove board
}
module lamp(x, y, ceil) if (!CUTAWAY) {
    paint("brass") { translate([ft(x), ft(y), ft(ceil - 3)]) cylinder(r = ft(0.05), h = ft(3), $fn = 8);
                     translate([ft(x), ft(y), ft(ceil - 3.2)]) cylinder(r1 = ft(0.15), r2 = ft(0.6), h = ft(0.3), $fn = 16); }
}
module interior() {
    for (r = ROOMS) lining(r);
    // waiting room: benches on the town wall and the street end, stove, clock, lamps
    bench(1.2, 8.2, TW + 0.1, 1);
    bench_y(13.5, 7.0, TW + 0.1, 1);
    stove(5.6, 12.0, C1);
    paint("oak") translate([ft(XP1 - PW / 2 - 0.25), ft(9.5), ft(FLOOR + 8.5)]) rotate([0, 90, 0]) cylinder(r = ft(0.9), h = ft(0.25), $fn = 32);
    lamp(5.5, 6, C1); lamp(5.5, 17, C1);
    // office: telegraph table along the bay windows, chair, ticket counter at the window, safe, stove
    paint("oak") { fbox(BX0 + 1.0, W + BD - TW - 1.9, FLOOR + 2.4, BL - 2.0, 1.8, 0.15);
                   for (x = [BX0 + 1.1, BX0 + BL - 1.3]) fbox(x, W + BD - TW - 1.8, FLOOR, 0.2, 1.6, 2.4);
                   fbox(16.4, W + BD - TW - 3.2, FLOOR, 1.4, 1.4, 1.5); fbox(16.4, W + BD - TW - 3.3, FLOOR + 1.5, 1.4, 0.15, 1.6);   // chair
                   fbox(XP1 + PW / 2, 11.5, FLOOR, 2.2, 4.5, 3.4); }                                                      // ticket counter
    paint("iron") fbox(XP2 - PW / 2 - 2.3, TW + 0.2, FLOOR, 2.0, 2.0, 3.2);                                             // safe
    stove(15.3, 7.0, C1);
    lamp(17, 13, C1);
    // baggage and express room: platform scale, two-wheel trunks, express boxes
    paint("iron") fbox(27.0, 10.0, FLOOR, 4.0, 3.0, 0.3);
    paint("iron") fbox(30.6, 10.2, FLOOR, 0.3, 0.3, 4.0);
    paint("crate") { fbox(24.2, TW + 0.2, FLOOR, 3, 2, 2); fbox(24.4, TW + 0.4, FLOOR + 2, 2.4, 1.6, 1.5); fbox(31.5, TW + 0.2, FLOOR, 2.4, 2.4, 2.2); }
    lamp(29, 11, C1);
    // freight room: crates, barrels, freight scale
    paint("crate") { for (i = [0 : 3]) fbox(L1 + 1 + i * 3.2, TW + 0.3, FLOOR, 2.8, 3, 2.6);
                     fbox(L1 + 1.5, TW + 0.5, FLOOR + 2.6, 2.4, 2.6, 2.0);
                     for (j = [0 : 2]) translate([ft(LT - 2.5), ft(W - TW - 2 - j * 2.4), ft(FLOOR)]) cylinder(r = ft(1), h = ft(3), $fn = 20); }
    paint("iron") fbox(L1 + 6, 12, FLOOR, 5, 4, 0.3);
    lamp(L1 + 9, 11, C2);
}

module fox_lake() {
    if (INTERIOR) {
        difference() { shell(); color("#6A5A48") { room_voids(); all_cuts(); } }
        interior();
    } else shell();
}

translate([ft(LT), 0, 0]) mirror([1, 0, 0]) fox_lake();
