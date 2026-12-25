// =====================================================================
//  MILWAUKEE ROAD (C.M.&St.P.) - WESTBY, WIS. PASSENGER STATION
//  Sparta - Viroqua branch (La Crosse Division). Agent left 13 Oct 1970; torn down soon after.
//  Stood at First and Milwaukee streets, Westby.  BUILT IN 1915 (sheet title block).
//  Rib Side Works, 20 Dec 2026, rev 2 (HAND-BUILT on the shared builder - not in the generator).
//  rev 1: from the 640 px album copy (measured).  rev 2: re-measured from the FULL-SIZE sheet (MPL 6192,
//  2560 px, dated 1915 in the MPL record): written dimensions used; hood on four posts over the bay and the door steps added.
//
//  SOURCES
//   - Album of Depot Plans 1919, Sheet 20 "Passenger Station, Westby, Wis." (private reference,
//     in copyright). Full-size copy: MPL MilwRoad item 6192 (2560 x 1769 px).
//     Floor plan, track side, town side and both end elevations.
//   - Photo in RSW/reference/Station photos web/Westby (index.csv): track side, black and white,
//     about 1940s-60s (Westby history blog). Matches the sheet: bay, two chimneys, freight door.
//     Blog caption says 1879 with an addition, but the sheet title block reads BUILT IN 1915 - the photo
//     matches the sheet, so it shows the 1915 station (the 1879 depot was replaced).
//  SHAPE: kept to the album plan (Tom's rule).
//  COLOURS: ESTIMATE - Milwaukee Road default light gray body, dark gray trim (the photo is b/w;
//   it shows a light body and a dark roof, which fits).
//  WRITTEN on the sheet: 76'-2" x 24'-0"; general waiting 20'3" x 23'0", ticket office 10'0" x 19'0",
//   smoking 11'0" x 23'0", freight 23'0" x 32'3"; town windows at 7'4", +7'0", +11'11" (then 49'11" to the
//   end); track windows 5'5", +6'3", and 5'0" past the 16'4" bay span; bay 2'6"+3'3"+4'6"+3'3"+2'6";
//   waiting-end windows 4'5" / 7'7" / 7'7" / 4'5"; freight-end door 12'0" from the track side.
//  KNOWN (sheet): rooms general waiting / ticket office with track-side bay
//   and a passage on the town side / smoking room / freight room; all openings on all four sides;
//   gable roof with shingles, ridge along the track, no eave brackets; two chimneys; lap siding.
//  MEASURED off the full sheet (end elevation, 24 ft = 14 px) - ESTIMATE +/- 0.5 ft: wall 14.5 ft to the
//   roof line, ridge 22.7 ft (0.68 rise per ft), eaves 2.5 ft, hood over the bay only (x 19.3-32.2 from the
//   waiting end, four posts) out about 3.6 ft, low steps in front of the doors and bay (x 14.4-38.2, 2.9 ft
//   out - plan outline), chimney tops 26.9 ft, window sills 3.9 ft, sash 3 x 6.5, bay 2.8 ft deep,
//   track doors at about 17.5 and 34.4 ft (track elevation).  Freight doors on the sheet start about
//   3 ft above grade (car-floor height); the builder hangs every door from FLOOR - ESTIMATE.
//   Town freight door, track freight door and the 4th town window are not dimensioned - scaled.
//  ESTIMATE: window and door sizes, freight door heights, rake overhang, platform, name boards,
//   interior fittings (builder best guess on the sheet's room layout), colours.
//  x along the track from the FREIGHT end, so seen from the track the waiting room is on the LEFT
//  as on the sheet. y = 0 town side, +y track side, feet.  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FREIGHT_TRANSOM = false;   // the sheet shows no small windows over the freight doors (24 Dec 2026)

// Default Milwaukee Road colours (no colour photo). Plain "#hex" lines so make_glb.py can read them.
COL_BODY  = "#BDBDB6";   // light gray siding (ESTIMATE)
COL_TRIM  = "#55585A";   // dark gray trim (ESTIMATE)
COL_SASH  = "#55585A";
COL_ROOF  = "#4E4A46";   // dark shingles (photo: dark roof)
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

L = 76 + 2 / 12;  W = 24;  PLATE = 14.5;  RISE = 0.68;  OV = 2.5;
function m(x) = L - x;          // sheet x (from the waiting-room end) -> model x (from the freight end)

// roof kind 5 here so the builder adds no eave brackets (none on the sheet); the gable roof is drawn below
BLOCKS = [[0, L, 0, W, PLATE, RISE, 5, OV, 0]];

WW = 3;  WH = 6.5;  WS = 3.9;                 // windows (sash size ESTIMATE, sills measured off the sheet)
WINS = [
  // track side (sheet): two in the waiting room, one in the smoking room
  [m(5 + 5 / 12), 1, WW, WH, WS], [m(11 + 8 / 12), 1, WW, WH, WS], [m(39 + 5 / 12), 1, WW, WH, WS],
  // town side (sheet): waiting room 2, passage 1, smoking room 1
  [m(7 + 4 / 12), 0, WW, WH, WS], [m(14 + 4 / 12), 0, WW, WH, WS], [m(26.25), 0, WW, WH, WS], [m(37.5), 0, WW, WH, WS],
  // waiting-room end (sheet x = 0, model x = L): three windows
  [4 + 5 / 12, 3, WW, WH, WS], [12, 3, WW, WH, WS], [19 + 7 / 12, 3, WW, WH, WS]];
DOORS = [
  [m(17.5), 1, 3, 7.5, 0], [m(34.4), 1, 3, 7.5, 0],      // track side: waiting room and smoking room
  [m(51.1), 1, 6.5, 10, 2],                                  // freight door, track side
  [m(59), 0, 6.5, 10, 2],                                  // freight door, town side
  [12, 2, 6.5, 10, 2]];                                    // freight door in the freight end
BAYS  = [[m(26 + 1 / 12), 1, 11, 2.8]];                  // ticket office bay: 11 ft at the wall (3'3" + 4'6" + 3'3"), 2.8 deep
BAY_SB = 3.25;                                            // each angled face covers 3'3" along the wall
CHIMS = [[m(21.5), 7.5, 26.9], [m(43), 12, 26.9]];       // office corner flue (town side of the ridge) and smoking / freight wall
ROOMS = [[0, 32.9, 3], [32.9, 11.5, 0], [44.4, 11, 1], [55.4, L - 55.4, 0]];   // freight 32'3" | smoking 11'0" | office 10'0" | waiting 20'3" (+ walls)
PLAT  = [-10, L + 20, 12, 0.6];

depot(BLOCKS, [], WINS, DOORS, [], CHIMS, PLAT, 0, ROOMS);   // bay drawn below (the builder's bay runs up through this low eave)

// ---- ticket office bay: three-sided, a window in each face (sheet), top kept under the eave ----
BAY_TOP = PLATE - BAYS[0][3] * RISE - 0.4;    // just under the hood roof over the bay (about 12.2 ft)
module bay_shape() let (b = BAYS[0], w = b[2], d = b[3])
    polygon([for (p = [[-w / 2, 0], [w / 2, 0], [w / 2 - BAY_SB, d], [-w / 2 + BAY_SB, d]]) [ft(p[0]), ft(p[1])]]);
module bay_faces() {                           // children(0) on the front face, children(1) on both angled faces
    b = BAYS[0];  x = b[0];  w = b[2];  d = b[3];
    ang = atan2(d, BAY_SB);
    translate([ft(x), ft(W + d) + 0.01, 0]) rotate([90, 0, 180]) children(0);
    for (s = [-1, 1]) translate([ft(x + s * (w / 2 - BAY_SB / 2)), ft(W + d / 2), 0])
        rotate([0, 0, -s * ang]) translate([0, 0.02, 0]) rotate([90, 0, 180]) children(1);   // face normal (d, BAY_SB) is ang off the front
}
module ticket_bay() {
    b = BAYS[0];
    paint("walls") translate([ft(b[0]), ft(W - 0.05), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) bay_shape();
    paint("foundation") translate([ft(b[0]), ft(W - 0.05), 0]) linear_extrude(ft(0.5)) bay_shape();
    paint("trim") translate([ft(b[0]), ft(W - 0.05), ft(BAY_TOP - 0.6)]) linear_extrude(ft(0.6)) offset(delta = ft(0.25)) bay_shape();   // cornice
    paint("trim") translate([ft(b[0]), ft(W - 0.05), ft(0.5)]) linear_extrude(ft(0.4)) offset(delta = ft(0.15)) bay_shape();           // water table
    bay_faces() { window(3.4, WH, WS); window(2.2, WH, WS); }
}
ticket_bay();

// gable roof with the ridge along the track (sheet), open gable ends with infill, no brackets
if (DEPOT_ROOF) { roof(0, L, 0, W, PLATE, RISE, 1, OV);  gable_ends(0, L, 0, W, PLATE, RISE, 1, 0); hood(); }

// hood: the track-side roof slope carried out over the bay on four posts (track elevation, end view)
HOOD = [m(32.2), 32.2 - 19.3, 3.6];           // x start (model), length, reach from the track wall
module hood() {
    x0 = HOOD[0]; l = HOOD[1]; r = HOOD[2];
    z0 = PLATE - OV * RISE;  z1 = PLATE - r * RISE;   // main eave line and hood eave line
    paint("roof") hull() { fbox(x0, W + OV - 0.5, z0, l, 0.5, 0.6); fbox(x0, W + r - 0.1, z1, l, 0.1, 0.6); }
    paint("trim") fbox(x0, W + r - 0.3, z1 - 0.6, l, 0.3, 0.6);                         // fascia
    paint("trim") for (x = [x0 + 0.2, x0 + l - 0.7]) fbox(x, W + OV - 0.5, z1 - 0.1, 0.5, r - OV + 0.5, 0.3);   // end returns
    paint("trim") for (i = [0 : 3]) fbox(x0 + 0.3 + i * (l - 1.1) / 3, W + r - 0.8, 1.0, 0.5, 0.5, z1 - 1.6);  // four posts
}
// low step / landing in front of both doors and the bay (plan outline)
paint("platform") fbox(m(38.2), W, 0, 38.2 - 14.4, 2.9, 1.0);

// name boards on both ends (ESTIMATE - not on the sheet)
module boards() for (e = [0, 1]) on_face(BLOCKS[0], W / 2, e ? 3 : 2) {
    paint("trim")  translate([-ft(4.8), ft(11.6), 0]) cube([ft(9.6), ft(1.3), ft(0.2)]);
    paint("doors") translate([-ft(4.5), ft(11.75), ft(0.2)]) cube([ft(9), ft(1), ft(0.05)]);
    paint("walls") translate([0, ft(11.9), ft(0.25)]) linear_extrude(ft(0.06))
        text("WESTBY", size = ft(0.75), font = "Liberation Sans:style=Bold", halign = "center");
}
boards();
