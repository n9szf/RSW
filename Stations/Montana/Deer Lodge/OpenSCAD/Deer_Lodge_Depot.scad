// =====================================================================
//  MILWAUKEE ROAD - DEER LODGE, MONT. PASSENGER DEPOT (1908)
//  401 Railroad Street, Deer Lodge.  Division point of the Pacific Extension:
//  engine terminal and the largest shops on the Lines West, later Rocky Mountain
//  Division headquarters (offices moved into this passenger station, March 1957).
//  STANDS - the Depot Church (Community Evangelical Free Church).
//  Rib Side Works, 8 Dec 2026.  HAND-BUILT (not made by the generator).
//  FIRST SHAPE MODEL for review - not cut into print sections.  Rev 2, 8 Dec 2026: form from
//  Google satellite and Street View (web) - two hipped blocks, tracks on the east.
//  Era modelled: as built, about 1909 (orange and maroon).
//
//  SOURCES (company first):
//   "History of PCE Construction" (company construction history, Michael Sol Collection,
//    Research Library / RSW / MRA - Chicago Milwaukee and St Paul): on the Colorado Jct -
//    state line section "engine terminals were built at Deer Lodge and Alberton with quite
//    extensive shops at the former place. Permanent frame depots have been built at the
//    important stations" (only Missoula got a brick depot).
//   Milwaukee Road Magazine Nov 1956 and Apr 1957 p 16: Rocky Mountain Division offices moved
//    from Butte into the Deer Lodge passenger station, completed early March 1957; offices
//    modernised (interior photos: tall multi-light windows).
//   Employes' Magazine Oct 1913 pp 7-9: the shops and roundhouse rebuilt 1912-13 (not modelled).
//   Web, to fill gaps (marked): NRHP nomination, Milwaukee Road Historic District, Harlowton
//    (npgallery 56890af5...): the Harlowton depot (1908) is "a single story, wood frame building
//    on a concrete foundation", 24 x 165 ft as built, steep gable roof of wood shingles,
//    beveled lap siding over a 4 ft vertical-board wainscot, 2-over-2 windows, boiler in a
//    basement under the centre, rooms: waiting area, dining area ("Deanery"), baggage room,
//    express room; colours orange upper walls with maroon trim (about 1909 to the mid-1930s),
//    white with black trim (late 1930s - early 1940s), light and dark gray (about 1947 on).
//    It says other examples of this depot design "still exist at their original locations in
//    Alberton and Deer Lodge".  Built 1908 (trainweb; waymarking "about 1907 or 1908").
//
//  KNOWN: frame depot (company); same design as Harlowton and Alberton (NRHP); stands.
//  WEB (Google, Sep 2025 Street View and satellite - modelling only, not for the book): hipped roofs
//   in two blocks, the south one taller; wood shingles; wide bracketed eaves; tracks east of the
//   building; overall roof about 136 x 41 ft.  Painted cream today.
//  ESTIMATE: wall sizes worked back from the roofs, heights, room order, window and door layout,
//   operator's bay, chimneys, platform, 1909 colours (taken from Harlowton).
//
//  Built on the shared depot builder ../../../_common/rsw_depot.scad.
//  Axes: x along the tracks, y = 0 town side, track side +y; feet.
//  SCALE: 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// COLOURS - 1909 to mid-1930s scheme of the sister depot at Harlowton (NRHP)
COL_BODY  = "#C8742F";   // orange upper walls
COL_TRIM  = "#6B1F24";   // maroon trim, wainscot, corner boards, brackets
COL_SASH  = "#6B1F24";
COL_ROOF  = "#6A5A4A";   // weathered wood shingles
COL_FOUND = "#A8A398";
COL_PLAT  = "#9A5A48";   // brick platform (Harlowton had scored paving brick - ESTIMATE here)
FLOOR = 1.5;             // ESTIMATE
WAIN  = 4;               // 4 ft vertical-board wainscot (Harlowton)

// ---- switches ----
TRACKS = true;           // main line and passing track in front of the depot
SIGNS  = true;           // DEER LODGE name boards on the gable ends (lettering = decal)

// ---- dimensions (feet) ----
// Rev 2 (8 Dec 2026) from Google satellite (2.38 px per ft) and Street View (Sep 2025):
// two HIPPED blocks end to end, not one gable.  Tracks on the EAST, Railroad St (town) on the west.
// x runs south to north along the tracks; y = 0 town (west) side, track (east) side +y, flush on both blocks.
//  South block: roof about 60 x 41 ft over the eaves, taller roof  -> walls 52 x 33 (ESTIMATE from roof)
//  North block: roof about 76 x 37 ft over the eaves, lower roof   -> walls 70 x 29
SL = 52; SW = 33;  NL = 70; NW = 29;  L = SL + NL;
S_PLATE = 13.5; S_RISE = 0.62;   // south block: higher, steeper hip
N_PLATE = 12.5; N_RISE = 0.50;   // north block: lower hip
OV = 4;                          // wide eaves on brackets (Street View)
W = SW;
BLK = [[0, SL, 0, SW, S_PLATE, S_RISE, 0, OV, 0],          // 0 south block (waiting room end - ESTIMATE)
       [SL, NL, SW - NW, NW, N_PLATE, N_RISE, 0, OV, 0]];  // 1 north block (Deanery, baggage, express - ESTIMATE)
function row(xs, side, w = 3, h = 6.5, sill = 3.2, b = 0) = [for (x = xs) [x, side, w, h, sill, b]];
WINS = concat(
    row([8, 16, 36, 44], 1), row([8, 18, 34, 44], 0), row([10, 23], 2, 3, 6.5, 3.2),          // south block
    row([66, 72, 84, 90, 102, 108], 1, 3, 6.5, 3.2, 1), row([64, 76, 88, 100, 112], 0, 3, 6.5, 3.2, 1),
    row([SW - NW + 9, SW - NW + 20], 3, 3, 6.5, 3.2, 1)
);
DOORS = [
    [26, 1, 3.5, 8, 0, 0], [26, 0, 3.5, 8, 0, 0],          // waiting room
    [78, 1, 3.5, 8, 0, 1], [96, 1, 7, 8, 1, 1], [116, 1, 8, 8, 2, 1],
    [94, 0, 7, 8, 1, 1]
];
BAYS = [[16 + 14, 1, 10, 3, 0]];                          // operator's bay, track side (ESTIMATE)
CHIMS = [[20, 16, 27], [80, 18, 23], [104, 18, 23]];
PLAT = [-15, L + 30, 16, 0.5];

depot(blocks = BLK, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = PLAT);

// gable-end name boards
if (SIGNS) for (x = [-0.25, L + 0.05]) paint("trim") fbox(x, SW / 2 - 4, 9.5, 0.2, 8, 1.4);   // name boards on the end walls

// track in front of the depot (main line) and a passing track (ESTIMATE spacing)
if (TRACKS) for (yc = [W + 16 + 7, W + 16 + 7 + 14]) {
    paint("doors") for (x = [-60 : 2 : L + 60]) fbox(x, yc - 4.25, 0, 0.7, 8.5, 0.5);
    paint("foundation") for (s = [-1, 1]) fbox(-60, yc + s * 2.354 - 0.12, 0.5, L + 121, 0.24, 0.5);
}
