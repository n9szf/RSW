// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. TRAINMEN'S BUNKHOUSE (1909; moved and enlarged 1920)
//  Individually listed: NRHP 89000210 "Milwaukee Road Bunkhouse", 526 Marie Ave (listed 31 Mar 1989);
//  also resource 1 of the South Cle Elum Yard district, NRHP 03000305 (2003). Moved about 1,000 ft
//  south-east in 1920 to clear the site for Substation No. 24, and the 28-room wing was added then.
//  Iron Horse Inn B&B from 1984; roof and second floor destroyed by fire 4 Nov 2018.
//  Modelled as it stood after the 1920 addition (railroad era, 1920-1974).
//  Rib Side Works, 28 Nov 2026.  FIRST SHAPE MODEL for review - not yet cut into print sections.
//
//  KNOWN (NRHP 89000210 text):
//    two-storey wood frame, L plan; front-gabled unit 51 ft along the sides; recessed, perpendicular
//    side-gabled wing 51 ft across its facade and 28 ft deep; post-and-pier foundation with a wood
//    skirt; drop siding with corner boards; gable roofs; brick chimney on the ridge of the front unit;
//    4/4 double-hung sash in plain architraves: five a floor on the wing facade, three across the
//    upper front gable with a small four-light attic window, a centred single door with a pair of
//    windows each side, another pair at the south-east corner; shed-roofed porch across the front
//    gable on plain posts with a railing, steps on the front and sides.
//  MEASURED FROM PHOTOS (Commons 2012, Cascade Rail Foundation 2018):
//    the front gable end scales to about 30 ft, using a 3 ft door and the window sizes. The
//    nomination types "21 feet", which cannot hold the three upper windows or two storeys under
//    that roof, so 30 ft is used here (TO CHECK against the 1919 USRA Trainmen's Building plans).
//    Main roof about 6 in 12; wing roof flatter (about 4 in 12) with its ridge below the main ridge;
//    the first window of each wing floor next to the junction is a pair.
//  ESTIMATE: wall heights, window places on the rear and ends, porch depth, chimney place, colours.
//    Not modelled: the non-historic standing-seam roof, rear kitchen, crotch deck/hot-tub porch and
//    the outside stair on the wing's north end (all post-1974).
//
//  Layout (feet): the front gable faces EAST (+x).  x = along the yard, y = 0 is the south side,
//  +y is north, toward the tracks.  Front unit x 0..51, y 0..30.  Wing x 0..28, y 30..81.
//  SCALE: 29 = G, 48 = O, 87 = HO.   PART: "all", "main", "wing", "porch".
//  ERA: "railroad" (Milwaukee Road gray, the RSW depot default) or "inn" (blue and white, 1990s-2018).
// =====================================================================
SCALE = 29;
PART  = "all";
ERA   = "railroad";
include <../../../_common/rsw_depot.scad>

FLOOR = 2.5;               // first floor above grade on posts and piers, behind a wood skirt
WAIN  = 0.6 - FLOOR;       // no belt course on the bunkhouse: drops the builder's belt onto the water table
COL_BODY = ERA == "inn" ? "#4D6C99" : "#BDBDB6";
COL_TRIM = ERA == "inn" ? "#F2F2EE" : "#55585A";
COL_SASH = COL_TRIM;
COL_ROOF = ERA == "inn" ? "#C9C7BF" : "#4E4A46";   // inn: standing-seam metal; railroad: shingles

L  = 51;  W  = 30;  PL = 22.0;  RISE  = 0.5;       // front-gabled unit (1909)
WL = 28;  WW = 51;  WP = 21.5;  WRISE = 0.35;      // side-gabled wing (1920)
WY = 21;                   // the wing block starts inside the front unit so its roof dies into the main slope
S1 = FLOOR + 2.5;  S2 = FLOOR + 12.5;  WH = 5.5;  WWID = 2.6;   // sills of the two floors, sash size

MAIN = [0, L, 0, W, PL, RISE, 1, 1.2, 0];
WING = [0, WL, WY, WW + (W - WY), WP, WRISE, 2, 1.2, 0];
function pair(x, side, sill, blk = 0) = [[x - 1.55, side, WWID, WH, sill, blk], [x + 1.55, side, WWID, WH, sill, blk]];
function both(list) = [for (f = [S1, S2]) for (w = list) [w[0], w[1], WWID, WH, f, w[2] == undef ? 0 : w[2]]];

WINS = concat(
    // front gable end (east, side 3 of the main unit): three upstairs, a pair each side of the door below
    [for (y = [6, 15, 24]) [y, 3, WWID, WH, S2]], pair(7, 3, S1), pair(23, 3, S1),
    [[15, 3, 2.2, 2.4, PL + 1.8]],                                    // four-light attic window
    // south side: four singles and the south-east corner pair, both floors
    both([[5, 0], [14, 0], [23, 0], [32, 0]]), pair(43, 0, S1), pair(43, 0, S2),
    // north side of the front unit, the part ahead of the wing
    [[34, 1, WWID, WH, S2], [44, 1, WWID, WH, S2], [34, 1, WWID, WH, S1]],
    // rear gable end (west) - estimate
    both([[8, 2], [22, 2]]), [[15, 2, 2.2, 2.4, PL + 1.8]],
    // wing facade (east, side 3 of the wing): a pair at the junction and four singles, both floors
    pair(W + 4, 3, S1, 1), pair(W + 4, 3, S2, 1), both([[W + 14.5, 3, 1], [W + 24.5, 3, 1], [W + 34.5, 3, 1], [W + 45, 3, 1]]),
    // wing rear (west): four singles and a pair - estimate from the 2018 photos
    both([[W + 6, 2, 1], [W + 16, 2, 1], [W + 26, 2, 1], [W + 36, 2, 1]]), pair(W + 46, 2, S1, 1), pair(W + 46, 2, S2, 1),
    // wing north gable end - estimate
    both([[8, 1, 1], [20, 1, 1]]), [[14, 1, 2, 2, WP + 1.5, 1]]);
DOORS = [[15, 3, 3.2, 7, 0], [44, 1, 3, 7, 0]];     // front entry; side door ahead of the wing (estimate)
CHIMS = [[31, W / 2, PL + RISE * W / 2 + 3]];

// 4/4 sash: a vertical muntin up the middle of each window (the builder draws the meeting rail)
module muntins() for (o = WINS) if (o[2] >= 2.5)
    on_face([MAIN, WING][o[5] == undef ? 0 : o[5]], o[0], o[1])
        paint("sash") translate([-ft(0.07), ft(o[4]), 0]) cube([ft(0.14), ft(o[3]), ft(0.18)]);

// wood skirt between grade and the first floor
module skirt() paint("foundation") {
    fbox(-0.05, -0.05, 0, L + 0.1, W + 0.1, FLOOR - 0.3);
    fbox(-0.05, W, 0, WL + 0.1, WW + 0.05, FLOOR - 0.3);
}

// front porch: deck, four plain posts, shed roof, railing, steps at the front centre and on the south side
PD = 8;  PE = 10.5;  PT = 12.3;                        // porch depth, eave and wall-line heights
module porch() {
    paint("platform") fbox(L, -0.5, 0, PD, W + 1, FLOOR);
    paint("trim") for (y = [0.2, 11.5, 18.5 - 0.6, W - 0.6]) fbox(L + PD - 0.8, y, FLOOR, 0.6, 0.6, PE - FLOOR);
    paint("trim") fbox(L + PD - 0.9, -0.3, PE - 0.8, 0.8, W + 0.6, 0.8);                  // beam
    paint("roof") hull() { fbox(L, -0.8, PT, 0.1, W + 1.6, 0.4); fbox(L + PD + 0.6, -0.8, PE - 0.2, 0.1, W + 1.6, 0.4); }
    // railing: top and bottom rails with square balusters, open at the front steps and the south steps
    rails = [[[L + PD - 0.5, 0.8], [L + PD - 0.5, 11.5]], [[L + PD - 0.5, 18.5], [L + PD - 0.5, W - 0.6]],
             [[L + 0.4, W - 0.4], [L + PD - 0.8, W - 0.4]], [[L + 0.4, 0.15], [L + PD - 4.8, 0.15]]];
    paint("trim") for (r = rails) {
        a = r[0]; b = r[1]; along_y = a[0] == b[0];
        n = floor(max(abs(b[0] - a[0]), abs(b[1] - a[1])) / 0.55);
        if (along_y) {
            for (z = [FLOOR + 0.3, FLOOR + 2.75]) fbox(a[0] - 0.1, a[1], z, 0.25, b[1] - a[1], 0.25);
            for (i = [0 : n]) fbox(a[0] - 0.05, a[1] + i * (b[1] - a[1]) / n, FLOOR + 0.3, 0.15, 0.15, 2.6);
        } else {
            for (z = [FLOOR + 0.3, FLOOR + 2.75]) fbox(a[0], a[1] - 0.1, z, b[0] - a[0], 0.25, 0.25);
            for (i = [0 : n]) fbox(a[0] + i * (b[0] - a[0]) / n, a[1] - 0.05, FLOOR + 0.3, 0.15, 0.15, 2.6);
        }
    }
    paint("platform") for (k = [1 : 3]) {                                   // three risers, top one nearest the deck
        fbox(L + PD + (k - 1), 11.6, 0, 1, 6.8, FLOOR * (1 - k / 4));         // front steps
        fbox(L + PD - 4.4, -k, 0, 4, 1, FLOOR * (1 - k / 4));                 // south steps
    }
}

module bunkhouse() {
    depot(blocks = [MAIN, WING], wins = WINS, doors = DOORS, chims = CHIMS);
    muntins();
    skirt();
    porch();
}

// PART clips (feet): main = front unit with its roof, wing = the 1920 wing and its roof,
// porch = deck, posts, railing, steps and porch roof (below the main roof's rake)
module clip(x0, y0, x1, y1, z0 = -1, z1 = 60) intersection() { fbox(x0, y0, z0, x1 - x0, y1 - y0, z1 - z0); children(); }
if (PART == "main") union() {
    clip(-3, -3, L + 0.01, W) bunkhouse();
    clip(L, -3, L + 1.5, W + 1.5, PT + 0.5) bunkhouse();           // rake overhang over the porch roof
}
else if (PART == "wing")  clip(-3, W, WL + 3, W + WW + 3) bunkhouse();
else if (PART == "porch") clip(L + 0.01, -5, L + PD + 5, W + 3, -1, PT + 0.5) bunkhouse();
else bunkhouse();
