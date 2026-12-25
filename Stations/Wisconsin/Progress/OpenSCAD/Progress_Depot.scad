// =====================================================================
//  MILWAUKEE ROAD - PROGRESS, WIS. 14 x 26 PASSENGER AND FREIGHT DEPOT (1901)
//  Source: Album of Depot Plans 1919, sheet 32, drawing A-604, Chicago, March 26 1901
//  (C.M.&St.P. Bridge and Building Dept., J. U. Nettenstrom architect, Chas. F. Loweth).
//  Drawings are private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL - not cut into print
//  sections.  Not in the generator (do not let make_depots.py overwrite it).
//
//  Line: Babcock - Romadka branch (ex Milwaukee, Dexterville & Northern), Rock township,
//  Wood County.  The stop was Tarbox Junction until renamed Progress, 13 Mar 1900.
//  Fate: GONE.  Dexterville - Lindsey abandoned Oct 1933 (Lindsey - Lynn Dec 1931).
//  No photo of the building found (10 Dec 2026); MPL mcml item 1106 "Busy day at
//  Progress" may show it - not yet seen.
//
//  KNOWN (from the sheet):
//   - 26 ft 0 x 14 ft 0, on posts (S.H. material) on footings.
//   - Waiting room 12 ft 3 and freight room 12 ft 3 inside, chimney on the partition,
//     seat along the town-side wall of the waiting room.
//   - Track side, from the waiting-room end: 5 ft 8, 5 ft 8, 5 ft 8, 9 ft 0 (to the end).
//     Waiting-room door 2 ft 10 x 7 ft 6 (four panels), one window, freight door
//     5 ft 0 x 8 ft 0 (vertical boards) with a ramp.  Step at the waiting door.
//   - Window in the waiting-room end wall (plan).  Town side and freight end: no
//     openings drawn on the plan.
//   - Drop siding, shingled gable roof, 1/4 pitch (6 in 12), ridge along the track.
//   - 12 ft 4 grade to plate, 10 ft 10 floor to ceiling (so floor about 1 ft 6 up).
//   - 4 ft 4 eave overhang both sides on 3 x 4 braces; about 3 ft 0 at the gable ends.
//  ESTIMATE (scaled from the sheet, about +/- 0.5 ft, or guessed):
//   - Door, window and freight-door centres (5.4, 10.4, 16.1 ft) scaled from the
//     elevation; the 5 ft 8 dimension ticks do not fall cleanly on them.
//   - Window 2.7 x 6.0 ft, sill 3.5 ft; overhang rafters flatter than the main roof
//     (drop about 1.4 ft over 4 ft 4, as drawn in the section); brace spacing.
//   - Chimney top 19.5 ft; platform and ramp sizes.
//   - Colours: RSW default light gray body, dark gray trim (no photo).
//
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.  Data below is measured from the
//  waiting-room end; the whole model is mirrored so the track side reads like the sheet
//  (waiting room on the left, freight door on the right).  Compass direction not known.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FREIGHT_TRANSOM = false;   // the sheet shows no small windows over the freight doors (24 Dec 2026)
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
FLOOR = 1.5;    // floor about 1 ft 6 above grade (12 ft 4 to plate less 10 ft 10)
WAIN  = -1.0;   // no belt course on the elevation: tuck the builder's belt into the water table

L  = 26;        // length along the track
W  = 14;        // width
PL = 12.33;     // grade to plate (12 ft 4, sheet)
RISE = 0.5;     // 1/4 pitch = 6 in 12
OV = 4.33;      // eave overhang, both sides (4 ft 4, sheet)
OVDROP = 1.4;   // ESTIMATE drop of the overhang rafters over 4 ft 4 (section)
RAKE = 3.0;     // gable-end overhang (3 ft 0, elevation)
RIDGE = PL + RISE * W / 2;

MAIN = [0, L, 0, W, PL, RISE, 5, 0, 0];   // roof drawn below (kind 5)

// four-panel passenger door, no transom (elevation), drawn in the wall plane
module panel_door(w, h) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") difference() {
        cube([ft(w), ft(h), ft(0.15)]);
        for (i = [0, 1], j = [0, 1]) translate([ft(0.3 + i * (w - 0.3) / 2), ft(0.5 + j * (h - 0.8) / 2), ft(0.1)])
            cube([ft((w - 0.9) / 2), ft((h - 1.4) / 2), ft(0.1)]);
    }
    paint("trim") {
        for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + 0.35), ft(0.25)]);
        translate([-ft(0.45), ft(h), 0]) cube([ft(w + 0.9), ft(0.4), ft(0.3)]);
    }
}
// freight door of vertical boards, no transom
module board_door(w, h) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") {
        cube([ft(w), ft(h), ft(0.15)]);
        for (x = [0.5 : 0.5 : w - 0.4]) translate([ft(x) - ft(0.03), 0, 0]) cube([ft(0.06), ft(h), ft(0.2)]);
    }
    paint("trim") {
        for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + 0.35), ft(0.25)]);
        translate([-ft(0.45), ft(h), 0]) cube([ft(w + 0.9), ft(0.4), ft(0.3)]);
    }
}
// 3 x 4 knee brace: a post on the wall face and a strut out to the overhang rafter.
// s = 0 town side (out to -y), 1 track side (out to +y)
module knee_brace(x, s, d) paint("trim") {
    yw = s ? W : -0.3;  dir = s ? 1 : -1;
    fbox(x - 0.15, yw, PL - 3.2, 0.3, 0.3, 3.2);                                   // post
    hull() { fbox(x - 0.15, yw, PL - 3.2, 0.3, 0.3, 0.3);
             fbox(x - 0.15, (s ? W : 0) + dir * d - (s ? 0.3 : 0), PL - OVDROP * d / OV - 0.4, 0.3, 0.3, 0.3); }
}

translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
depot(blocks = [MAIN],
      wins = [
        [10.4, 1, 2.7, 6.0, 3.5],      // track side, waiting room
        [7.0,  2, 2.7, 6.0, 3.5]       // waiting-room end (plan)
      ],
      chims = [[12.9, 7.0, 19.5]],
      plat = [-6, L + 12, 10, 0.3]);

// doors (own modules: the sheet shows no transoms)
on_face(MAIN, 5.4, 1) panel_door(2.83, 7.5);
on_face(MAIN, 16.1, 1) board_door(5.0, 8.0);

// step at the waiting-room door and ramp at the freight door (ESTIMATE sizes)
paint("platform") {
    fbox(3.6, W, 0, 3.6, 1.2, 0.9);
    hull() { fbox(13.2, W, 0, 5.8, 0.6, FLOOR); fbox(12.6, W + 3.0, 0, 7.0, 0.1, 0.3); }
}

// main roof (1/4 pitch) to the wall line, with the gable rake
paint("roof") {
    roof_solid(-RAKE, L + 2 * RAKE, 0, W, PL, RISE, 1);
    // flatter overhangs on both eaves (section)
    for (s = [0, 1]) hull() {
        fbox(-RAKE, s ? W - 0.1 : 0, PL, L + 2 * RAKE, 0.1, 0.5);
        fbox(-RAKE, s ? W + OV - 0.1 : -OV, PL - OVDROP, L + 2 * RAKE, 0.1, 0.5);
    }
}
paint("trim") {
    for (s = [0, 1]) fbox(-RAKE, s ? W + OV - 0.3 : -OV, PL - OVDROP - 0.5, L + 2 * RAKE, 0.3, 0.6);   // fascia
    // corner boards and water table (builder's), plus a frieze at the plate
    fbox(-0.15, -0.15, PL - 0.8, L + 0.3, W + 0.3, 0.5);
}
gable_ends(0, L, 0, W, PL, RISE, 1, 0);

// knee braces: at each corner and the partition, both eaves (ESTIMATE spacing)
for (x = [0.4, 12.9, L - 0.4], s = [0, 1]) knee_brace(x, s, OV - 0.6);
}
