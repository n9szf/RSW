// =====================================================================
//  MILWAUKEE ROAD (C.M.&ST.P.) - STANDARD 18 X 36 FT DEPOT, DESIGNED 1900
//  HAND-BUILT 18 Dec 2026 from the TMR (Milwaukee Road Railfans Association) page 12 drawing:
//  end elevation, front (track-side) elevation and floor plan.  Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Standard 18x36 depot 1900 / Magazine plans.
//  Same plan as the 1919 Album of Depot Plans, sheet 03.  Replaces the 24 Nov generator shape model.
//  Built at: Fostoria and St. Olaf, Iowa; Alpha, Bixby, Chandler, Pratt, Granada, Okabena,
//  Whalan, Minn.; Brooks, James, Buena Vista, Long Grove, Trent, Utica, Vienna, Twin Brooks, S.D.
//
//  KNOWN (written on the plan): 36'-0" x 18'-0"; waiting room 19'-8"; freight room 15'-4";
//  office 10'-0" inside the waiting room behind a 6 ft partition, with a square bay to the track;
//  wall 20'-0" from track centre; drop siding, shingle roof, one chimney at the partition.
//  SCALED from the elevations (about 18 px/ft on the copy): roof edge 11.4 ft, ridge about 20 ft,
//  pitch about 7.8 in 12, 4 ft overhang on all four sides, corner brackets, 3 x 6.5 ft 2-over-2
//  windows (sill 3.8), bay 8.5 x 3 ft under the eave, freight doors 6 ft both sides with transoms.
//  ESTIMATE: floor height, ceiling, chimney size, end-window positions (no window drawn on the
//  freight-room end), bay side windows, all furniture, colours (RSW default light / dark gray).
//
//  x along the track, y = 0 town side, y = 18 track side, z = 0 grade; feet.  Finished model has the
//  waiting room at the x = 36 end (see the mirror below).
//  SCALE: 29 = G, 48 = O, 87 = HO, 1 = full size in mm (1:1 detail models).
//  Switches: INTERIOR (rooms and fittings), ROOF (false = roof and ceilings off to look in).
//  Colours use the shared PAINTS so make_glb.py builds the coloured GLB (-D PAINT="<name>").
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

INTERIOR = true;
COL_GLASS = "#BFD6E0";        // light, clear glass (Tom 18 Dec: windows more transparent); see-through in the GLB
GLASS_ALPHA = 0.15;           // and see-through in the OpenSCAD view
ROOF     = true;

FLOOR  = 1.0;                 // floor above grade (overrides the shared 1.5) - ESTIMATE from the door sills
L = 36;  W = 18;              // over the walls
WT = 0.5;                     // frame wall, 6 in
PITCH = 0.65;                 // rise per ft (about 7.8 in 12)
OV = 4;                       // overhang, eaves and rakes
EDGE = 11.4;                  // underside of the roof at its outer edge (scaled)
PLATE = EDGE + OV * PITCH;    // where the roof plane meets the wall face (14.0)
RIDGE = PLATE + W / 2 * PITCH;// 19.85 (scaled 20)
SOFF = EDGE - 0.5;            // underside of the boxed soffit
CEIL = 12.0 + FLOOR;          // ceiling (ESTIMATE, 12 ft rooms)
PART = 20.4;                  // centre of the waiting / freight partition (0.5 + 19'-8" + 0.2)
BAY = [11.8, 8.5, 3.0];       // bay x0, length, depth (scaled; plan and front elevation agree)

// openings [x (or y on the ends), side, w, h, sill]  side 0 town, 1 track, 2 x=0 end, 3 x=36 end
WINS = [[3.5, 1, 3, 6.5, 3.8],                     // waiting room, track side
        [5.2, 0, 3, 6.5, 3.8], [14.5, 0, 3, 6.5, 3.8],   // waiting room, town side (plan)
        [9.0, 2, 3, 6.5, 3.8]];                     // waiting-room end (plan + end elevation)
PDOOR = [8.2, 1, 3, 7.5];                           // passenger door with transom, track side
FDOOR = 26.9;  FDW = 6;  FDH = 7.6;                 // freight doors both sides

MAIN = [0, L, 0, W];

// ---------------------------------------------------------------- helpers
module win2(w, h, sill) {                // 2-over-2 sash: shared window plus the vertical muntin
    window(w, h, sill);
    paint("sash") translate([-ft(0.07), ft(sill), 0]) cube([ft(0.14), ft(h), ft(0.2)]);
}
module cut(w, h, z) translate([-ft(w) / 2, ft(z), -ft(WT + 0.4)]) cube([ft(w), ft(h), ft(WT + 0.6)]);
module openings() {
    for (o = WINS) on_face(MAIN, o[0], o[1]) cut(o[2], o[3], o[4]);
    on_face(MAIN, PDOOR[0], PDOOR[1]) cut(PDOOR[2], PDOOR[3] + 1.4, FLOOR);
    for (s = [0, 1]) on_face(MAIN, FDOOR, s) cut(FDW, FDH + 1.5, FLOOR);
    fbox(BAY[0] + WT, W - WT - 0.3, FLOOR, BAY[1] - 2 * WT, WT + 0.6, SOFF - 0.3 - FLOOR);   // bay opening
}
module freight_door() {                  // vertical-board door with a transom of lights (front elevation)
    translate([-ft(FDW) / 2, ft(FLOOR), 0]) {
        paint("doors") translate([0, 0, ft(0.1)]) cube([ft(FDW), ft(FDH), ft(0.15)]);
        paint("trim") {
            for (i = [1 : 7]) translate([ft(i * FDW / 8) - ft(0.04), 0, ft(0.25)]) cube([ft(0.08), ft(FDH), ft(0.05)]);
            for (x = [-ft(0.35), ft(FDW)]) translate([x, 0, 0]) cube([ft(0.35), ft(FDH + 1.6), ft(0.25)]);
            translate([-ft(0.35), ft(FDH), 0]) cube([ft(FDW + 0.7), ft(0.25), ft(0.25)]);             // transom bar
            translate([-ft(0.5), ft(FDH + 1.5), 0]) cube([ft(FDW + 1.0), ft(0.4), ft(0.35)]);         // head
            for (i = [1 : 4]) translate([ft(i * FDW / 5) - ft(0.05), ft(FDH + 0.25), 0]) cube([ft(0.1), ft(1.25), ft(0.18)]);
        }
        paint("glass") translate([0, ft(FDH + 0.25), 0]) cube([ft(FDW), ft(1.25), ft(0.06)]);
    }
}
module bench_y(x, y, l) paint("doors") {   // bench along y, back to the x = 0 wall
    fbox(x, y, FLOOR, 1.5, l, 1.4); fbox(x, y, FLOOR, 0.2, l, 3);
}

// The plan and front elevation put the waiting room on the LEFT seen from the track. Everything
// below is drawn with the waiting room at x = 0 and then mirrored, so in the finished model the
// waiting room is at the x = 36 end (left as you face the track side) and y = 0 stays the town side.
translate([ft(L), 0, 0]) mirror([1, 0, 0]) depot_18x36();
module depot_18x36() {
// ---------------------------------------------------------------- shell
paint("foundation") { fbox(0, 0, 0, L, W, 0.5); fbox(BAY[0], W, 0, BAY[1], BAY[2], 0.5); }

paint("walls") difference() {
    union() {
        fbox(0, 0, 0.5, L, W, PLATE - 0.5);
        fbox(BAY[0], W - 0.1, 0.5, BAY[1], BAY[2] + 0.1, SOFF - 0.5);                         // bay
        for (x = [0, L - WT]) translate([ft(x), 0, ft(PLATE)]) rotate([90, 0, 90])            // gable ends
            linear_extrude(ft(WT)) polygon([[0, 0], [ft(W), 0], [ft(W / 2), ft(W / 2 * PITCH)]]);
    }
    if (INTERIOR) {
        fbox(WT, WT, FLOOR, L - 2 * WT, W - 2 * WT, (ROOF ? CEIL : PLATE + 1) - FLOOR);
        fbox(BAY[0] + WT, W - 0.2, FLOOR, BAY[1] - 2 * WT, BAY[2] - WT + 0.2, (ROOF ? SOFF - 0.4 : SOFF + 1) - FLOOR);
        openings();
        // bay windows: two in front, one in each side
        for (x = [14.0, 17.9]) on_face([BAY[0], BAY[1], W, BAY[2]], x, 1) cut(2.7, 6.5, 3.8);
        for (s = [2, 3]) on_face([BAY[0], BAY[1], W, BAY[2]], W + 1.55, s) cut(1.5, 6.5, 3.8);
    }
}
// water table, corner boards, bay corner posts, wall trim under the soffit
paint("trim") {
    difference() { fbox(-0.15, -0.15, 0.5, L + 0.3, W + 0.3, 0.45); fbox(0.1, 0.1, 0.4, L - 0.2, W - 0.2, 0.7); }
    for (x = [-0.2, L - 0.2], y = [-0.2, W - 0.2]) fbox(x, y, 0.5, 0.4, 0.4, SOFF - 0.5);
    for (x = [BAY[0] - 0.15, BAY[0] + BAY[1] - 0.25]) fbox(x, W + BAY[2] - 0.25, 0.5, 0.4, 0.4, SOFF - 0.5);
    for (y = [-0.15, W - 0.05]) fbox(-0.15, y, SOFF - 0.7, L + 0.3, 0.2, 0.7);                // frieze board
}
for (o = WINS) on_face(MAIN, o[0], o[1]) win2(o[2], o[3], o[4]);
on_face(MAIN, PDOOR[0], PDOOR[1]) door(PDOOR[2], PDOOR[3], 0);
for (s = [0, 1]) on_face(MAIN, FDOOR, s) freight_door();
for (x = [14.0, 17.9]) on_face([BAY[0], BAY[1], W, BAY[2]], x, 1) win2(2.7, 6.5, 3.8);
for (s = [2, 3]) on_face([BAY[0], BAY[1], W, BAY[2]], W + 1.55, s) win2(1.5, 6.5, 3.8);

// ---------------------------------------------------------------- roof
A = atan(PITCH);
SLOPE = (W / 2 + OV) / cos(A);
if (ROOF) {
    paint("roof") for (s = [0, 1]) {
        hull() { fbox(-OV, s ? W + OV - 0.1 : -OV, EDGE, L + 2 * OV, 0.1, 0.55);
                 fbox(-OV, W / 2 - 0.05, RIDGE, L + 2 * OV, 0.1, 0.55); }
        // shingle courses (exposure about 0.6 ft at this size)
        translate([ft(-OV), ft(W / 2), ft(RIDGE + 0.55 / cos(A))]) rotate([s ? -A : A, 0, 0])
            for (d = [0.6 : 0.6 : SLOPE - 0.3]) translate([0, s ? ft(d) : -ft(d) - ft(0.06), -ft(0.02)])
                cube([ft(L + 2 * OV), ft(0.06), ft(0.07)]);
    }
    paint("roof") fbox(-OV, W / 2 - 0.45, RIDGE + 0.5, L + 2 * OV, 0.9, 0.25);                    // ridge board
    paint("trim") {
        for (s = [0, 1]) {
            fbox(-OV, s ? W : -OV, SOFF, L + 2 * OV, OV, 0.5);                                      // boxed soffit
            fbox(-OV - 0.1, s ? W + OV - 0.05 : -OV - 0.15, EDGE - 0.5, L + 2 * OV + 0.2, 0.2, 0.9);  // fascia
            for (xe = [-OV - 0.15, L + OV]) hull() {                                                 // rake boards
                fbox(xe, s ? W + OV - 0.2 : -OV, EDGE - 0.4, 0.15, 0.2, 0.95);
                fbox(xe, W / 2 - 0.1, RIDGE - 0.4, 0.15, 0.2, 0.95); }
        }
        // corner brackets, two at each corner (one under the eave, one under the rake) - front + end elevations
        for (x = [0, L], y = [0, W]) {
            translate([ft(x + (x ? -0.4 : 0.4)), ft(y), ft(SOFF - 2.6)]) rotate([0, 0, y ? 0 : 180]) bracket(3.0, 2.6);
            translate([ft(x), ft(y + (y ? -0.4 : 0.4)), ft(SOFF - 2.6)]) rotate([0, 0, x ? -90 : 90]) bracket(3.0, 2.6);
        }
        for (x = [-0.25, L]) fbox(x, W / 2 - 0.2, RIDGE - 5.5, 0.25, 0.4, 5.3);                   // gable king post
    }
    paint("chimney") {                                                       // brick flue at the partition
        fbox(PART + 0.2, 9.0, CEIL, 1.6, 1.6, 23.6 - CEIL);
        fbox(PART + 0.0, 8.8, 23.6, 2.0, 2.0, 0.4);                         // corbel
        fbox(PART + 0.1, 8.9, 24.0, 1.8, 1.8, 0.3);
    }
}

// ---------------------------------------------------------------- platform (track side, to 6 ft short of the track centre)
paint("platform") difference() {
    fbox(-8, 0, 0, L + 16, W + 14, FLOOR - 0.15);
    fbox(-0.01, -0.01, -0.1, L + 0.02, W + 0.02, 2);
    fbox(BAY[0], W - 0.1, -0.1, BAY[1], BAY[2] + 0.1, 2);
}

// ---------------------------------------------------------------- interior (plan; fittings ESTIMATE)
if (INTERIOR) {
    paint("doors") { fbox(WT, WT, FLOOR - 0.06, L - 2 * WT, W - 2 * WT, 0.07);                  // board floors
                     fbox(BAY[0] + WT, W - 0.3, FLOOR - 0.06, BAY[1] - 2 * WT, BAY[2] - WT + 0.3, 0.07); }
    if (ROOF) paint("stucco") fbox(WT, WT, CEIL - 0.02, L - 2 * WT, W - 2 * WT, 0.1);          // plaster ceiling
    // wainscot in the waiting room and office (wood), cut at the doors
    paint("doors") difference() {
        fbox(WT - 0.04, WT - 0.04, FLOOR, PART - 0.2 - WT + 0.04, W - 2 * WT + 0.08, 3.3);
        fbox(WT, WT, FLOOR - 0.1, PART, W - 2 * WT, 4);
        openings();
    }
    // full-height partition, door to the freight room at the track end
    paint("stucco") {
        fbox(PART - 0.2, WT, FLOOR, 0.4, 14.1 - WT, CEIL - FLOOR);
        fbox(PART - 0.2, 17.1, FLOOR, 0.4, W - WT - 17.1, CEIL - FLOOR);
        fbox(PART - 0.2, 14.1, FLOOR + 7.2, 0.4, 3.0, CEIL - FLOOR - 7.2);
    }
    // office: 6 ft partition along y = 11.5, angled ticket-window panel, open doorway at the west side
    paint("doors") {
        fbox(12.2, 11.3, FLOOR, PART - 0.2 - 12.2, 0.3, 6);
        difference() {
            hull() { fbox(12.1, 11.3, FLOOR, 0.3, 0.3, 6); fbox(10.3, 14.9, FLOOR, 0.3, 0.3, 6); }
            hull() { fbox(11.55, 12.2, FLOOR + 3.6, 0.1, 0.1, 1.8); fbox(10.85, 13.9, FLOOR + 3.6, 0.1, 0.1, 1.8); }
        }
        hull() { fbox(11.3, 12.4, FLOOR + 3.5, 0.6, 0.6, 0.12); fbox(10.6, 14.0, FLOOR + 3.5, 0.6, 0.6, 0.12); }   // ticket shelf
        fbox(10.3, 14.9, FLOOR, 0.3, 0.3, 7.2);                                                      // door post
        fbox(12.5, 18.4, FLOOR, 7.2, 2.0, 2.6);                                                      // telegraph table in the bay
        fbox(15.2, 16.4, FLOOR, 1.5, 1.5, 1.6);                                                      // agent's chair
        fbox(17.8, 11.7, FLOOR, 2.2, 1.0, 6.0);                                                      // ticket case
    }
    paint("trim") fbox(12.6, 12.0, FLOOR, 2.0, 2.0, 3.0);                                            // safe
    // waiting room: benches along the town wall and the west end, coal stove near the flue
    bench(1.0, WT, 18.5, 0);
    bench_y(WT, 2.4, 13.0);
    paint("trim") { fbox(17.0, 8.0, FLOOR, 2.0, 2.0, 3.0); fbox(17.7, 8.7, FLOOR + 3.0, 0.5, 0.5, 4.0);
                    fbox(17.7, 8.7, FLOOR + 6.6, PART - 17.7, 0.5, 0.5); }                            // stove + pipe
    // freight room: platform scale, crates, barrels, two-wheel truck
    paint("trim") { fbox(21.5, 7.0, FLOOR, 4.5, 4.0, 0.25); fbox(21.5, 6.6, FLOOR, 0.5, 0.5, 4.6); }
    paint("doors") {
        for (i = [0 : 2]) fbox(31.0 + (i % 2) * 0.4, 1.0 + i * 2.8, FLOOR, 3.5 - (i % 2), 2.5, 2 + (i % 3) * 0.7);
        for (i = [0 : 1]) translate([ft(33.5 + i * 1.3), ft(14.5), ft(FLOOR)]) cylinder(d = ft(1.9), h = ft(2.9), $fn = 16);
        fbox(24.0, 13.0, FLOOR, 1.8, 0.3, 4.2);
    }
}
}
