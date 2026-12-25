// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. PASSENGER AND FREIGHT DEPOT (1909)
//  Coast Division crew-change point, Kittitas County. Standard "Type V" depot.
//  Rib Side Works. FIRST SHAPE MODEL for review - not cut into print sections.
//  rev 2, 20 Dec 2026: corrected from photos and satellite (see below).
//
//  KNOWN: 132 x 24 ft (HistoryLink 10642, quoting Borleske). Rectangular wood frame,
//    bell-cast hipped roof, deep soffits, knee brackets, gabled dormers on the north and
//    south slopes, operator's bay on the south (track) side. West to east: ticket office /
//    agency, waiting room, beanery (middle), freight/baggage room (east end) with large
//    sliding doors north and south. Later kitchen addition on the north side. Main line
//    runs SOUTH of the depot (NRHP 03000305).
//  rev 2 FROM PHOTOS AND SATELLITE (reference/Stations/South Cle Elum/Depot, INDEX.txt):
//    - Esri satellite: roof about 39 x 10 m (128 x 33 ft) with eaves - 132 x 24 walls fit.
//    - 2012 colour photo (Commons Cle Elum 48) and c1915 (CWU Krueger 166):
//      ONE gable dormer per slope, over the operator's bay near the WEST end, three small
//      windows in its face (was two dormers per slope); dormer already there by c1915.
//      Bay about 10 ft wide, about 21 ft from the west end (was 12).
//      Roof steeper than first shape (rise about 0.75 per ft, was 0.6); cedar shingles.
//      Walls about 12.5 ft to the plate; windows about 2.8 x 6.4 ft, sills on the wainscot;
//      passenger doors 3 x 7 ft with a transom; two windows in the west end.
//      Lap siding over a panelled wainscot about 4.4 ft above grade.
//      Colours as restored: orange walls, maroon wainscot, trim, sash, brackets, doors
//      (the 1909 - mid-1930s scheme also used at Deer Lodge / Harlowton) - TDQ-781.
//  STILL ESTIMATE: ridge height and exact pitch, window spacing east of the bay, north side
//    and freight end openings, kitchen addition, chimneys, platform. Album sheet 146
//    "Cle Elum, Wash. 1918" is not online - ask MPL (TDQ-778, TDQ-780).
//  Built with the shared depot builder ../../../_common/rsw_depot.scad (x along the track,
//  x = 0 WEST end, y = 0 town (north) side, track (south) side +y, feet).
//  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
LAP_Z0 = FLOOR + WAIN;       // the lap siding starts above the painted band (24 Dec 2026)

// colours from the 2012 photo of the restored depot (TDQ-781)
COL_BODY = "#D4872E";     // orange siding
COL_TRIM = "#7A2222";     // maroon trim, brackets, wainscot, fascia
COL_SASH = "#7A2222";
COL_DOOR = "#6A1E1E";
COL_ROOF = "#6F6253";     // weathered cedar shingles
WAIN = 2.9;               // wainscot top 4.4 ft above grade (FLOOR 1.5 + 2.9)

L = 132; W = 24; PLATE = 14; OV = 4;  // PLATE = top of the wall frame, hidden inside the roof
EAVE = 12.2;            // top of the fascia; its underside (soffit) about 11.6 ft - above the window heads (photo)
KICK = 0.45;            // bell-cast kick: shallow slope from the eave to 1 ft inside the wall line
PITCH = 0.95;           // main slope (rise per ft) to the ridge - steep, as in the photos (ESTIMATE)
DORM_Z = 13.4;          // dormer walls start here (inside the roof)
BAY_X = 21; BAY_W = 10; BAY_D = 3;
SILL = 4.4; WW = 2.8; WH = 6.4;          // window width, height, sill above grade

// maroon panelled wainscot skin round the main block and the bay, cut for the doors
// bell-cast hipped roof drawn here (builder roof kind 5 = none)
module cle_elum_roof() {
    z1 = EAVE + (OV + 1) * KICK;                          // top of the kick, 1 ft inside the wall line
    ridge = z1 + (W / 2 - 1) * PITCH;
    paint("roof") {
        hull() { fbox(-OV, -OV, EAVE - 0.4, L + 2 * OV, W + 2 * OV, 0.4); fbox(1, 1, z1 - 0.4, L - 2, W - 2, 0.4); }
        hull() { fbox(1, 1, z1 - 0.4, L - 2, W - 2, 0.4); fbox(W / 2, W / 2 - 0.05, ridge - 0.4, L - W, 0.1, 0.4); }
    }
    paint("trim") fbox(-OV, -OV, EAVE - 1.0, L + 2 * OV, W + 2 * OV, 0.6);         // fascia and soffit
    paint("trim") {                                                                  // knee brackets
        for (x = [3 : 7 : L - 2], s = [0, 1])
            translate([ft(x), s ? ft(W) : 0, ft(EAVE - 1.0 - 2.6)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.8, 2.6);
        for (y = [4, 12, 20], s = [0, 1])
            translate([s ? ft(L) : 0, ft(y), ft(EAVE - 1.0 - 2.6)]) rotate([0, 0, s ? -90 : 90]) bracket(OV * 0.8, 2.6);
    }
}
// operator's bay, own height so it stops under the soffit
module cle_elum_bay() {
    top = EAVE - 1.0;
    pts = [[-BAY_W / 2, 0], [BAY_W / 2, 0], [BAY_W / 2 - BAY_D * 0.7, BAY_D], [-BAY_W / 2 + BAY_D * 0.7, BAY_D]];
    paint("walls") translate([ft(BAY_X), ft(W), ft(0.5)]) linear_extrude(ft(top - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    // windows in the three faces
    for (f = [[0, BAY_D, 0, BAY_W - 2 * BAY_D * 0.7 - 1.2], [1, 0, 0, 0], [-1, 0, 0, 0]]) if (f[0] == 0)
        paint("glass") fbox(BAY_X - f[3] / 2, W + BAY_D + 0.02, SILL, f[3], 0.08, WH);
    for (s = [-1, 1]) paint("glass")
        translate([ft(BAY_X + s * (BAY_W / 2 - BAY_D * 0.35)), ft(W + BAY_D / 2), ft(SILL)])
            rotate([0, 0, s * -55]) translate([-ft(1.1), ft(0.06), 0]) cube([ft(2.2), ft(0.08), ft(WH)]);
}
module wainscot(doors) {
    top = FLOOR + WAIN;
    paint("trim") difference() {
        union() {
            difference() { fbox(-0.08, -0.08, 0.5, L + 0.16, W + 0.16, top - 0.5); fbox(0.05, 0.05, 0, L - 0.1, W - 0.1, top + 1); }
            translate([ft(BAY_X), ft(W), ft(0.5)]) linear_extrude(ft(top - 0.5))     // bay
                offset(delta = ft(0.08)) polygon([[-ft(BAY_W / 2), 0], [ft(BAY_W / 2), 0],
                    [ft(BAY_W / 2 - BAY_D * 0.7), ft(BAY_D)], [ft(-BAY_W / 2 + BAY_D * 0.7), ft(BAY_D)]]);
        }
        for (d = doors) let (s = d[1])                                                // door openings
            if (s == 0) fbox(d[0] - d[2] / 2, -1, FLOOR, d[2], 2, d[3]);
            else if (s == 1) fbox(d[0] - d[2] / 2, W - 1, FLOOR, d[2], 2, d[3]);
            else if (s == 2) fbox(-1, d[0] - d[2] / 2, FLOOR, 2, d[2], d[3]);
            else fbox(L - 1, d[0] - d[2] / 2, FLOOR, 2, d[2], d[3]);
    }
    // panel battens on the wainscot, track and town sides
    paint("trim") for (x = [2 : 4 : L - 1], s = [0, 1])
        if (len([for (d = doors) if (d[1] == s && abs(d[0] - x) < d[2] / 2 + 0.4) 1]) == 0 &&
            !(s == 1 && abs(x - BAY_X) < BAY_W / 2 + 0.3))
            fbox(x - 0.15, s ? W + 0.06 : -0.14, 0.6, 0.3, 0.08, FLOOR + WAIN - 0.8);
}

// gable dormer over the operator's bay: face just behind the wall line, steep gable,
// three small sash, maroon bargeboards. side 0 north, 1 south (track).
module dormer(x, side, w = 11, h = 3.2, d = 10, pitch = 1.0) {
    yf = side == 1 ? W - 0.6 : 0.6;
    y0 = side == 1 ? yf - d : yf;
    gh = w / 2 * pitch;                                      // gable height
    paint("walls") {
        fbox(x - w / 2, y0, DORM_Z - 0.6, w, d, h + 0.6);
        translate([ft(x), ft(y0), ft(DORM_Z + h)]) rotate([-90, 0, 0])               // gable infill
            linear_extrude(ft(d)) polygon([[-ft(w / 2), 0], [ft(w / 2), 0], [0, -ft(gh)]]);
    }
    paint("roof") for (s = [-1, 1]) hull() {                 // the two dormer roof slopes
        fbox(x + s * (w / 2 + 0.7) - 0.05, y0 - (side ? 0 : 0.8), DORM_Z + h - 0.7 * pitch, 0.1, d + 0.8, 0.35);
        fbox(x - 0.05, y0 - (side ? 0 : 0.8), DORM_Z + h + gh, 0.1, d + 0.8, 0.35);
    }
    yface = side == 1 ? yf + 0.02 : yf - 0.1;
    paint("trim") for (s = [-1, 1]) hull() {                 // bargeboards on the face
        fbox(x + s * (w / 2 + 0.7) - 0.15, yface + (side ? 0.8 : -0.8) * 0, DORM_Z + h - 0.7 * pitch - 0.3, 0.3, 0.12, 0.5);
        fbox(x - 0.15, yface, DORM_Z + h + gh - 0.2, 0.3, 0.12, 0.5);
    }
    paint("trim") fbox(x - w / 2, yface, DORM_Z + h - 0.3, w, 0.12, 0.35);           // frieze under the gable
    for (k = [-1, 0, 1]) {                                   // three small sash
        paint("glass") fbox(x + k * 1.6 - 0.6, yface, DORM_Z + h + 0.4, 1.2, 0.08, 2.2);
        paint("sash") difference() {
            fbox(x + k * 1.6 - 0.8, yface + (side ? 0.02 : -0.02), DORM_Z + h + 0.2, 1.6, 0.1, 2.6);
            fbox(x + k * 1.6 - 0.6, yface - 0.5, DORM_Z + h + 0.4, 1.2, 1, 2.2);
        }
    }
}

DOORS = [[12.5, 1, 3, 7, 0],                                   // agency, track side (photo)
         [41, 1, 3.5, 7, 0], [57, 1, 3.5, 7, 0],               // waiting room
         [80, 1, 3.5, 7, 0],                                   // beanery
         [48, 0, 3.5, 7, 0],                                   // town-side entry
         [112, 1, 8, 8.5, 2], [112, 0, 8, 8.5, 2],             // freight/baggage sliders
         [12, 3, 3.5, 7.5, 0]];                                // east end door into freight room

depot(blocks = [[0, L, 0, W, PLATE, 0.75, 5, OV, 0],
                [64, 16, -6, 6.2, 10, 0.5, 0, 2, 0]],          // kitchen addition, north side (estimate)
      wins   = concat(
                // track (south) side: agency (west of the bay), waiting room, beanery
                [[5, 1, WW, WH, SILL], [28.5, 1, WW, WH, SILL], [33.5, 1, WW, WH, SILL],
                 [46, 1, WW, WH, SILL], [51, 1, WW, WH, SILL], [63, 1, WW, WH, SILL], [68, 1, WW, WH, SILL],
                 [74, 1, WW, WH, SILL], [86, 1, WW, WH, SILL]],
                // town (north) side (estimate)
                [[6, 0, WW, WH, SILL], [14, 0, WW, WH, SILL], [26, 0, WW, WH, SILL], [36, 0, WW, WH, SILL],
                 [56, 0, WW, WH, SILL], [86, 0, WW, WH, SILL]],
                // west end: two windows (photo)
                [[8, 2, WW, WH, SILL], [16, 2, WW, WH, SILL]],
                // freight room: high small sash each side of the sliding doors
                [[100, 1, 3, 3, 7], [124, 1, 3, 3, 7], [100, 0, 3, 3, 7], [124, 0, 3, 3, 7]],
                // kitchen addition, north face
                [[72, 0, 3, 5, 4.5, 1]]),
      doors  = DOORS,
      chims  = [[22, 12, 28], [62, 12, 28]],                   // two chimneys (c1915 photo)
      plat   = [-12, 156, 14, 0.8],
      rooms  = [[0, 26, 1], [26, 36, 0], [62, 28, 6], [90, 42, 3]]);   // agency, waiting, beanery, freight

cle_elum_roof();
cle_elum_bay();
wainscot(DOORS);
dormer(BAY_X, 1);      // south slope (track side), over the bay
dormer(BAY_X, 0);      // north slope, opposite (NRHP: dormers on both slopes)
