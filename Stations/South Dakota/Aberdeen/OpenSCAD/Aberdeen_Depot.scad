// =====================================================================
//  MILWAUKEE ROAD - ABERDEEN, S. DAK. PASSENGER STATION (1911)
//  Main Street and Railroad Avenue (10 Railroad Ave SW), Aberdeen.  Division point
//  (Hastings & Dakota / later Aberdeen Division headquarters) on the Pacific Extension main
//  line; the western end of passenger service from 1964.  Last passenger train
//  17 Apr 1969.  STANDS - offices; on the National Register (1977).
//  Rib Side Works, 8 Dec 2026.  HAND-BUILT (not made by the generator).
//  FIRST SHAPE MODEL for review - not cut into print sections.  Rev 2, 8 Dec 2026: sizes and form
//  from Google satellite and Street View (web).
//  Era modelled: 1911 as built.
//
//  SOURCES (company first):
//   Employes' / Milwaukee Magazine: Jul 1917 (lawn between the passenger station and the freight
//   office); Jan 1931 (lawn west of the passenger station); Sep 1943 (Red Cross-U.S.O. canteen
//   opened in the passenger station 19 Aug 1943; new platform arrangement in service); Jul 1946
//   (remodelling); May 1947 (offices redecorated - white ceilings, light green walls); Jul-Aug 1957
//   (dispatcher's office moved into the old express office; superintendent and trainmaster into
//   the old "beanery").  1910 annual report: Aberdeen yard improvements.
//   Web, to fill gaps (marked): NRHP nomination 77001238 (1977): Prairie-style influence; two-storey
//   brick on a concrete foundation with a ONE-STOREY ADDITION ON THE WEST WALL; LOW-PITCH HIP ROOF
//   OF RED TILE with wide eaves; concrete stringcourse under the second-floor windows; double-hung
//   windows, those on the first floor with transoms; north (track) entrances framed by brick
//   pilasters and plain entablatures; a PORTE COCHERE over the west entrance; Main St on the east,
//   Railroad Ave on the south, tracks on the north; "the largest brick passenger depot standing in
//   South Dakota".  Wikipedia: railroad offices upstairs; basement model railroad club today.
//
//  WEB (Google satellite and Street View - modelling only, not for the book): main block roof about
//   173 x 62 ft, west wing roof about 200 x 45 ft, dark red-brown brick, red tile, paired windows,
//   drive-through bay between the wing and the main block.
//  ESTIMATE: wall sizes worked back from the roofs, heights, window and door layout, room order
//   (waiting room east toward Main St, ticket office, lunch room "beanery" and express office west),
//   chimneys, platform.
//
//  Built on the shared depot builder ../../../_common/rsw_depot.scad.
//  Axes: x along the tracks, west to east (Main St at the x-max end); y = 0 is the south (town,
//  Railroad Ave) face; tracks on the north (+y); feet.   SCALE: 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// COLOURS - ESTIMATE (TDQ)
COL_BRICK = "#7A3A2C";   // dark red-brown brick (Street View)
COL_TRIM  = "#D9D2BF";   // concrete stringcourse, sills, cornice, soffits
COL_STONE = "#C9C2AE";   // concrete base
COL_FOUND = "#C9C2AE";
COL_ROOF  = "#A5432C";   // red tile
COL_SASH  = "#3E3A30";   // dark green-black sash (ESTIMATE)
COL_PLAT  = "#9C9890";
FLOOR = 2.5;

TRACKS = true;           // main line and a station track on the north side
PORTE  = true;           // porte cochere (drive-through bay) at the east end of the west wing

// ---- dimensions (feet) ----
// Rev 2 (8 Dec 2026) from Google satellite (50 ft = 75 px, 1.17 px per ft) and Street View (web,
// modelling only): two-storey main block, roof about 173 x 62 ft over the eaves; a long one-storey
// west wing, roof about 200 x 45 ft; red tile low hip roofs; dark red-brown brick; light band between
// the floors; regular paired windows; an open drive-through bay where the wing meets the main block.
// x = west to east (Main St beyond the east end); y = 0 south (Railroad Ave) face; tracks north (+y).
WL = 196; MX0 = WL; ML = 164; MW = 53;        // main block x 196..360, y 0..53 (walls - ESTIMATE from the roof)
M_SOFF = 25; RISE = 0.30; OV = 4.5;
M_PLATE = M_SOFF + OV * RISE;
AX0 = 0; AL = WL - 26; AY0 = 8; AW = 38;      // one-storey west wing, x 0..170
PC = [AL, 26];                                // porte cochere bay x 170..196 under the wing roof line
A_SOFF = 13.5; A_OV = 3.5; A_PLATE = A_SOFF + A_OV * RISE;
SILL1 = 3.5; H1 = 9;                          // first floor: double-hung + transom (drawn as one tall opening)
SILL2 = 15.5; H2 = 6;                         // second floor
SC = SILL2 - 0.9;                             // concrete stringcourse under the second-floor windows

BLK = [
    [MX0, ML, 0, MW, M_PLATE, RISE, 0, OV, 2],          // 0 main block
    [AX0, AL, AY0, AW, A_PLATE, RISE, 0, A_OV, 2]       // 1 west wing
];
function row(xs, side, w, h, sill, b = 0) = [for (x = xs) [x, side, w, h, sill, b]];
function pairs(xs) = [for (x = xs) for (d = [-2.1, 2.1]) x + d];
XP = [MX0 + 12 : 20 : MX0 + ML - 8];                     // paired window bays along the main block
WINS = concat(
    row(pairs(XP), 0, 3.4, H2, SILL2), row(pairs(XP), 1, 3.4, H2, SILL2),
    row(pairs([12, 41]), 2, 3.4, H2, SILL2), row(pairs([12, 41]), 3, 3.4, H2, SILL2),
    row(pairs([MX0 + 12, MX0 + 52, MX0 + 72, MX0 + 112, MX0 + 132, MX0 + 152]), 0, 3.4, H1, SILL1),
    row(pairs([MX0 + 12, MX0 + 52, MX0 + 92, MX0 + 132, MX0 + 152]), 1, 3.4, H1, SILL1),
    row(pairs([12, 41]), 3, 3.4, H1, SILL1),                                                  // Main St end
    row([for (x = [10 : 14 : AL - 8]) x], 0, 3.4, 6, 4, 1), row([20, 60, 100, 140], 1, 3.4, 6, 4, 1)
);
DOORS = [
    [MX0 + 32, 1, 6, 9, 1, 0], [MX0 + 92, 1, 6, 9, 1, 0], [MX0 + 112, 1, 6, 9, 1, 0], // track-side entrances (pilasters added below)
    [MX0 + 32, 0, 6, 9, 1, 0], [MX0 + 92, 0, 6, 9, 1, 0],                            // Railroad Ave entrances
    [26.5, 3, 6, 9, 1, 0],                                                             // Main St end
    [MW / 2, 2, 6, 9, 1, 0],                                                           // west entrance, under the porte cochere
    [40, 1, 8, 9, 2, 1], [80, 1, 8, 9, 2, 1], [120, 1, 8, 9, 2, 1],                    // baggage and express doors, track side
    [60, 0, 8, 9, 2, 1]
];
CHIMS = [[MX0 + 40, 26, M_PLATE + 9], [MX0 + 120, 26, M_PLATE + 9], [60, 26, A_PLATE + 7]];
PLAT = [-30, MX0 + ML + 60, 22, 0.6];

depot(blocks = BLK, wins = WINS, doors = DOORS, chims = CHIMS, plat = PLAT);

// ---- details the builder does not draw on brick blocks ----
module band(x0, l, y0, w, z, t) paint("trim") fbox(x0 - 0.2, y0 - 0.2, z, l + 0.4, w + 0.4, t);
band(MX0, ML, 0, MW, 0, 2.5);                 // concrete base
band(AX0, AL, AY0, AW, 0, 2.5);
band(MX0, ML, 0, MW, SC, 0.8);                // light band (stringcourse) between the floors
band(MX0, ML, 0, MW, SILL1 - 0.5, 0.4);
band(AX0, AL, AY0, AW, 4 - 0.5, 0.4);
paint("trim") { fbox(MX0 - OV, -OV, M_SOFF - 0.3, ML + 2 * OV, MW + 2 * OV, 0.3);           // plain boxed soffits
                fbox(AX0 - A_OV, AY0 - A_OV, A_SOFF - 0.3, AL + A_OV, AW + 2 * A_OV, 0.3); }
// brick pilasters and plain entablatures at the track-side entrances (NRHP)
for (x = [MX0 + 32, MX0 + 92, MX0 + 112]) {
    paint("brick") for (s = [-1, 1]) fbox(x + s * 4.6 - 0.9, MW, 0, 1.8, 0.9, 13.2);
    paint("trim")  fbox(x - 6, MW, 13.2, 12, 1.1, 1.6);
}
// porte cochere: open bay between the wing and the main block, brick piers, roof in line with the wing
if (PORTE) {
    paint("brick") for (x = [PC[0], PC[0] + PC[1] - 2.2], y = [AY0, AY0 + AW - 2.2]) fbox(x, y, 0, 2.2, 2.2, A_SOFF - 0.4);
    paint("trim") { fbox(PC[0], AY0, A_SOFF - 1.6, PC[1], AW, 1.2); fbox(PC[0], AY0 - A_OV, A_SOFF - 0.3, PC[1], AW + 2 * A_OV, 0.3); }
    paint("roof") hull() { fbox(PC[0], AY0 - A_OV, A_SOFF, PC[1], AW + 2 * A_OV, 0.5);
                           fbox(PC[0], AY0 + AW / 2 - 0.5, A_SOFF + (AW / 2 + A_OV) * RISE, PC[1], 1, 0.5); }
    paint("platform") fbox(PC[0], AY0 - 12, 0, PC[1], AW + 24, 0.2);
}
// tracks on the north side
if (TRACKS) for (yc = [MW + 22 + 7, MW + 22 + 7 + 14]) {
    paint("doors") for (x = [-80 : 2 : MX0 + ML + 80]) fbox(x, yc - 4.25, 0, 0.7, 8.5, 0.5);
    paint("trim")  for (s = [-1, 1]) fbox(-80, yc + s * 2.354 - 0.12, 0.5, MX0 + ML + 161, 0.24, 0.5);
}
