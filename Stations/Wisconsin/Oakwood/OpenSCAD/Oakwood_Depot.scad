// =====================================================================
//  MILWAUKEE ROAD (C.M.&St.P.) - OAKWOOD, WIS. PASSENGER STATION
//  Chicago - Milwaukee main line, Town of Oak Creek, Milwaukee County (Oakwood Road area).
//  STATUS: GONE - no building survives (web check 26 Nov 2026; nothing found after closing).
//  The line was moved about 950 ft east and double-tracked in 1906; this station probably dates from then
//  (the "built in" date on the small sheet cannot be read).
//  Rib Side Works, 20 Dec 2026, rev 2 (HAND-BUILT on the shared builder - not in the generator).
//  rev 1 (10 Dec): first shape.  rev 2: re-measured from the 640 px album copy (Tom 20 Dec: use the
//  small sheets); square-cornered bay, paired bay windows, high band window in the freight end,
//  lower roof, vertical-board wainscot, door steps, name boards, interior on the sheet's room layout.
//
//  SOURCE: Album of Depot Plans 1919, Sheet 17 "Passenger Station, Oakwood, Wis." (private reference,
//   in copyright; small copy only). Track side elevation, one end elevation (the freight end) and floor plan.
//  SHAPE: kept to the album plan (Tom's rule).
//  KNOWN (drawn): hip roof with one chimney at the waiting room / office wall; lap siding over a vertical-
//   board wainscot on a concrete base; rooms waiting room / office with an operator's table in a SQUARE
//   bay on the track side / baggage and freight room; track side (from the waiting end): one window,
//   passenger door with transom and steps, bay with two windows, freight slider; town side: waiting-room
//   window, office window, freight door; freight end: one high five-light band window, centred;
//   waiting end: two windows (plan marks), benches along that wall.
//  MEASURED off the 640 px copy (about 5.2 px per ft) - ESTIMATE +/- 0.5 ft:
//   48'-4" x 20'-8" (the written total reads about 48'-4"; the old 49'-4" reading did not fit the drawing);
//   partitions 17.0 and 28.4 ft from the waiting end; bay 19.5-28.8 ft, 3.2 ft deep; floor 1.2 ft;
//   wainscot top 4.1 ft; siding / frieze top 11.3 ft; eave 11.8 ft, overhang about 4.5 ft; ridge 18.4 ft;
//   window sills 4.5, heads 10.6 ft; freight doors about 6 x 9.6 ft; chimney 17.0 ft from the waiting end, top 21.3 ft.
//  ESTIMATE: everything above, window sash sizes, bay side windows (not visible on the small copy), the
//   town side and waiting end elevations (not drawn), platform, name boards, interior fittings, colours.
//  COLOURS: ESTIMATE - Milwaukee Road default light gray body, dark gray trim, dark roof (no photo).
//  Coordinates below are SHEET coordinates: x from the WAITING-ROOM end, y = 0 town side, +y track side,
//  feet.  The building is mirrored so that seen from the track the waiting room is on the LEFT as on the
//  sheet.  SCALE: 29 = G, 48 = O, 87 = HO.  -D DEPOT_ROOF=false lifts the roof off to see the rooms.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)

// Default Milwaukee Road colours (no colour photo). Plain "#hex" lines so make_glb.py can read them.
COL_BODY  = "#BDBDB6";   // light gray siding (ESTIMATE)
COL_TRIM  = "#55585A";   // dark gray trim (ESTIMATE)
COL_SASH  = "#55585A";
COL_ROOF  = "#4E4A46";   // dark shingles (ESTIMATE)
COL_DOOR  = "#4A2E1C";
COL_BRICK = "#8E4A36";
COL_FOUND = "#A8A398";
COL_GLASS = "#BFD6E0";
COL_STUC  = "#D8CDB2";
COL_STONE = "#9A8F7E";
COL_PLAT  = "#8E8A84";
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH]];

L = 48 + 4 / 12;  W = 20 + 8 / 12;
FLOOR = 1.2;  WAIN = 2.9;                    // belt course at 4.1 ft (top of the vertical-board wainscot)
OV = 4.5;  EAVE = 11.8;  RISE = 0.445;       // ridge = EAVE + RISE * (W / 2 + OV) = 18.4 ft
PLATE = EAVE + OV * RISE;                    // builder plate (roof line at the wall)

// roof kind 5: the builder draws no roof and no eave brackets (none on the sheet); hip roof drawn below
BLOCKS = [[0, L, 0, W, PLATE, RISE, 5, OV, 0]];

WW = 2.6;  WH = 6.1;  WS = 4.5;              // window sash (ESTIMATE), sill above grade
BAY = [19.5, 28.8, 3.2];                     // x from, x to, depth (plan)
WINS = [
  [5.8, 1, WW, WH, WS],                                  // track side, waiting room
  [8.0, 0, WW, WH, WS], [22.9, 0, WW, WH, WS],           // town side: waiting room, office
  [5.3, 2, WW, WH, WS], [15.0, 2, WW, WH, WS],           // waiting end (plan marks; elevation not drawn)
  [W / 2, 3, 6.0, 1.6, 9.4]];                            // freight end: high five-light band window
DOORS = [
  [12.7, 1, 3.0, 7.5, 0],                                // passenger door, track side (transom over)
  [38.6, 1, 6.2, 9.6, 2],                                // freight slider, track side
  [38.5, 0, 5.8, 9.6, 2]];                               // freight door, town side
CHIMS = [[17.0, 10.2, 21.3]];                            // at the waiting room / office wall
ROOMS = [[0, 17.0, 0], [17.0, 11.4, 1], [28.4, L - 28.4, 3]];   // waiting | office | baggage and freight
PLAT  = [-8, L + 16, 12, 0.5];

// ---- operator's bay: square corners (plan), two windows in front, one in each side (ESTIMATE) ----
module oper_bay() {
    x0 = BAY[0]; bl = BAY[1] - BAY[0]; d = BAY[2]; top = EAVE - 0.6;   // up to the boxed soffit
    paint("walls") fbox(x0, W - 0.05, 0.5, bl, d + 0.05, top - 0.5);
    paint("foundation") fbox(x0 - 0.05, W - 0.05, 0, bl + 0.1, d + 0.1, 0.9);
    paint("trim") {
        fbox(x0 - 0.15, W, FLOOR + WAIN - 0.2, bl + 0.3, d + 0.15, 0.35);                       // belt
        for (x = [x0 - 0.15, x0 + bl - 0.25]) fbox(x, W + d - 0.25, 0.5, 0.4, 0.4, top - 0.5);   // corner boards
    }
    for (x = [22.2, 25.9]) translate([ft(x), ft(W + d) + 0.01, 0]) rotate([90, 0, 180]) window(WW, WH, WS);
    for (s = [0, 1]) translate([ft(s ? x0 + bl : x0) + (s ? 0.01 : -0.01), ft(W + d / 2), 0])
        rotate([90, 0, s ? 90 : -90]) window(1.6, WH, WS);
}

// ---- five lights in the freight-end band window (sheet end elevation) ----
module band_lights() paint("sash") for (i = [1 : 4])
    fbox(L + 0.01, W / 2 - 3 + i * 1.2 - 0.08, 9.4, 0.2, 0.16, 1.6);

// ---- vertical-board wainscot: battens between the water table and the belt, left clear at openings ----
function clear(x, gaps) = len([for (g = gaps) if (x > g[0] - 0.3 && x < g[1] + 0.3) 1]) == 0;
module battens() paint("walls") {
    sp = 0.75;  z0 = 0.9;  h = FLOOR + WAIN - 0.2 - z0;
    for (x = [0.6 : sp : L - 0.4]) {
        if (clear(x, [[11.2, 14.2], [BAY[0], BAY[1]], [35.5, 41.7]])) fbox(x, W, z0, 0.12, 0.08, h);   // track side
        if (clear(x, [[35.6, 41.4]])) fbox(x, -0.08, z0, 0.12, 0.08, h);                               // town side
    }
    for (y = [0.6 : sp : W - 0.4]) { fbox(-0.08, y, z0, 0.08, 0.12, h); fbox(L, y, z0, 0.08, 0.12, h); }
    for (x = [BAY[0] + 0.4 : sp : BAY[1] - 0.3]) fbox(x, W + BAY[2], z0, 0.12, 0.08, h);                // bay front
}

// ---- concrete base up to the floor (drawn on both elevations) ----
module base() paint("foundation") difference() {
    fbox(-0.1, -0.1, 0, L + 0.2, W + 0.2, 0.9);
    fbox(0.3, 0.3, -0.1, L - 0.6, W - 0.6, 1.1);
}

// ---- steps at the passenger door (plan outline) ----
module steps() paint("platform") { fbox(9.6, W, 0, 6.4, 2.2, 0.6); fbox(10.1, W, 0, 5.4, 1.1, FLOOR); }

translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(BLOCKS, [], WINS, DOORS, [], CHIMS, PLAT, 0, ROOMS);
    oper_bay();
    band_lights();
    battens();
    base();
    steps();
    if (DEPOT_ROOF) roof(0, L, 0, W, PLATE, RISE, 0, OV);        // hip roof, boxed eave all round
}

// name boards on both ends (ESTIMATE - not on the sheet); outside the mirror so the lettering reads right.
// Model coordinates: x = 0 is the freight end (side 2), x = L the waiting end (side 3).
MB = [0, L, 0, W];
module board(z, bw = 8.6) {
    paint("trim")  translate([-ft(bw / 2), ft(z), 0]) cube([ft(bw), ft(1.2), ft(0.2)]);
    paint("doors") translate([-ft(bw / 2 - 0.3), ft(z + 0.15), ft(0.2)]) cube([ft(bw - 0.6), ft(0.9), ft(0.05)]);
    paint("walls") translate([0, ft(z + 0.3), ft(0.25)]) linear_extrude(ft(0.06))
        text("OAKWOOD", size = ft(bw > 7 ? 0.6 : 0.5), font = "Liberation Sans:style=Bold", halign = "center");
}
on_face(MB, W / 2, 2) board(7.4);     // freight end: under the band window
on_face(MB, W / 2, 3) board(9.6, 6.4);   // waiting end: between the two windows, under the eave
