// =====================================================================
//  MILWAUKEE ROAD (C.M.& St.P.) - SAVANNA, ILL. PASSENGER STATION, PORCH,
//  KITCHEN WING, PAVILION AND BAGGAGE & EXPRESS HOUSE
//  Rib Side Works, 7 Dec 2026 (thread ST-02).  HAND-BUILT - not made by the depot generator.
//  Rev 2d (7 Dec): porch trusses (B-937), ticket window front (B-939), wainscot cap (B-940)
//  Rev 2c (7 Dec): porch columns in line with the side walls and the porch gable boarded eave to eave
//   (Tom: the end canopy looked narrower than the building; the 1912 photo agrees, sheet 03 had them 6 ft in)
//  Rev 1b (7 Dec): front GABLE over the porch with a SAVANNA board, from Tom's photo of the depot
//   about 1912 (Research Library / ... / Savanna / Photos (private)); the main roof hips only at the lunch end.
//
//  SOURCE: C.M.& St.P. Engineering Department, Chicago, "Savanna Passenger Station",
//   drawn Sept 4 1911, revised to April 1 1912; ICC structure 16-839, drawings B-930 (main floor
//   plan, sheet 03), B-931 (elevations, sheet 04), B-932 (cross sections, sheet 05), details
//   B-934 to B-940.  Milwaukee Public Library, MilwRoad 8094 (private - in copyright):
//   Research Library / RSW / Stations / Illinois / Savanna / MPL drawings 1912 full size.
//  ERA: 1912 as built (Tom, TDQ-732), painted in the 1927 "maroon and gold" (Milwaukee Road
//   Magazine, June 1927 p 47; Tom, TDQ-740), with interiors.
//
//  KNOWN (sheets, dimensions to face of studs):
//   main building 96'-0 x 36'-0; open porch 27'-8 long under the same hip roof at the
//   waiting-room end, on two 2 x 2 ft columns 6 ft in from each side.  Floor 1'-6 above the
//   platform, ceiling 14'-4 (plaster on metal lath), eave overhang 5'-0, hip roof about 0.59
//   rise per foot (10'-8 truss rise over 18 ft).  Shingles dipped in red creosote stain.
//   6 in lap siding, 3'-0 wainscot band outside; 5'-0 vertical board wainscot with plaster
//   panels inside; 3/4 in maple floors.  Rooms (sheet 03): general waiting room 27'-10 wide,
//   women's rest room, women's and men's toilets, passage, ticket office 15'-6 in a
//   three-sided track bay, conductors' room, smoking room 17'-2, lunch room 27'-2 with a
//   29'-0 U-shaped lunch counter and stools.
//   Service wing 119'-0 x 26'-0 under one gable roof: kitchen, pantry, refrigerator and
//   store room 21'-6; open pavilion 28'-0; baggage room 20'-9; express room 48'-9.  Clear
//   height 14'-7 1/2, eave overhang 3'-0, ridge 22'-10 1/2 above the platform; gable end with
//   vertical boards and three 28 x 20 gable windows (B-938).
//  REV 2 (7 Dec, TDQ-743): wing 7'-0 from the town face and 3'-0 back from the track face (B-929
//   foundation plan); sash sizes from B-933 (A 10'-0 triple, B 6'-8 pair, C 3'-0, D bay 44/34, E 32/22);
//   baggage and express doors and windows from the B-930 upper plan (baggage one sliding door each side,
//   two windows to the pavilion, solid wall to the express room; express three sliding doors track side,
//   one town side, two end windows); kitchen with pantry, refrigerator and store room on the track side;
//   pavilion corner columns and pilasters, porch piers and porch gable windows (B-938).
//  ESTIMATE: window and door centres scaled from the dimension strings, sliding door widths (6 ft),
//   chimney tops, platform, colour shades (maroon, gold, red roof, oak, plaster, maple), furniture shapes.
//
//  x along the track from the waiting-room end wall (porch at negative x, express end at
//  x = 215); y = 0 the TOWN side, y = 36 the TRACK side; z = 0 the platform.  Feet.
//  SCALE: 29 G, 48 O, 87 HO.  -D SHOW_ROOF=false = cut-away (no roofs or ceilings).
//  -D INTERIOR=false leaves out the furniture.
// =====================================================================
SCALE = 29;

// interior paints are declared before the include so PAINTS (re-declared below) can see them
COL_OAK   = "#8A5A2B";   // ESTIMATE oak wainscot, casings, benches, counters
COL_PLAST = "#D9CCA8";   // ESTIMATE cream plaster
COL_CEIL  = "#E6DDC6";   // ESTIMATE plaster ceiling
COL_FLOOR = "#C49660";   // 3/4 in maple floors (sheet 03); shade ESTIMATE
COL_METAL = "#262628";   // radiators, range, stool frames
include <../../../_common/rsw_depot.scad>

// 1927 "maroon and gold" (Magazine June 1927): maroon siding, gold trim (Tom, TDQ-743a, 7 Dec 2026).
// Shades ESTIMATE, matched to the Milwaukee Road maroon and the golden yellow used on Viroqua.
COL_BODY  = "#6B1E22";   // maroon siding (TDQ-743a: Tom's 1912 photo shows a dark body with light trim)
COL_TRIM  = "#C99634";   // gold trim, corner boards, frieze, brackets, fascia, columns
COL_SASH  = "#C99634";   // gold sash (light in the photo)
COL_DOOR  = "#4E1518";   // dark maroon doors (dark in the photo)
COL_ROOF  = "#8A3A2A";   // shingles dipped in red creosote stain (sheets 04, 05)
COL_BRICK = "#8E4A36";   // chimneys
COL_FOUND = "#9E9A92";   // concrete
COL_PLAT  = "#8E8A84";   // ESTIMATE platform
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
COL_STUC  = "#D8CDB2";
COL_STONE = "#9A8F7E";
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH],
          ["oak", COL_OAK], ["plaster", COL_PLAST], ["ceiling", COL_CEIL], ["floor", COL_FLOOR], ["metal", COL_METAL]];

SHOW_ROOF = true;
INTERIOR  = true;

// ---- main building (sheet 03 / 05) ----
FLOOR = 1.5;  WAIN = 3.0;           // floor above platform; outside wainscot band (sheet 04)
T  = 0.5;                           // outside wall thickness
L  = 96;  W = 36;
CEIL  = FLOOR + 14.33;              // 14'-4 rooms
PLATE = CEIL + 0.6;
OV = 5;  RISE = 0.59;
PORCH = 27.67;                      // porch length beyond the end wall (x = -27.67 .. 0)
MAIN = [0, L, 0, W];

// ---- service wing (sheet 03 upper plan, sheet 05) ----
WY = 7;   WW = 26;                  // B-929 foundation plan: 7'-0 from the town face, 3'-0 back from the track face
KX = L;        KL = 21.5;           // kitchen, pantry, refrigerator, store room
PX = KX + KL;  PL = 28;             // open pavilion
BX = PX + PL;  BL = 20.75;          // baggage room
EX = BX + BL;  EL = 48.75;          // express room   (ends at x = 215)
WFLOOR = 0.4;  WFL_K = FLOOR;      // floor top just above the 0.3 ft foundation so it shows (sheet: about 2 in)       // baggage / express floor at the platform, kitchen at the lunch-room floor
WCEIL = WFLOOR + 14.63;             // 14'-7 1/2 clear
WPLATE = WCEIL + 0.5;  WOV = 3;  WRISE = 0.577;
KIT  = [KX, KL, WY, WW];
BAG  = [BX, BL + EL, WY, WW];

// ---- openings ----
// sash types (sheet 04): A triple 26-40-26, B pair, C single 26, E small high (toilets)
WS = FLOOR + 3.0;  WH = 6.3;        // two 34 in sash plus rails
// B-933: A 26/34 + 40/34 + 26/34, 10'-0 over the frame; B pair of 32/34, 6'-8; C single 26/34, 3'-0; E 32/22 (2 made)
function win(t) = t == "A" ? [10.0, WH, WS] : t == "B" ? [6.7, WH, WS] : t == "C" ? [2.9, WH, WS] : [2.9, 4.2, WS + WH - 4.2];
// [x, side, type]   sides: 0 town, 1 track, 2 porch end (x = 0, centre is y), 3 lunch end (x = 96)
WINS = [
  [10.5, 1, "A"], [62.7, 1, "B"], [74.7, 1, "B"], [89.3, 1, "B"],                                  // track side
  [10.33, 0, "A"], [23.67, 0, "C"], [31.0, 0, "E"], [37.25, 0, "E"], [45.17, 0, "C"],
  [58.6, 0, "A"], [73.5, 0, "B"], [81.3, 0, "C"], [89.2, 0, "B"],                                   // town side
  [8.1, 2, "C"], [27.9, 2, "C"], [5, 3, "C"]];
// doors [x, side, w, h]  (double doors with a transom; curved steps outside, sheet 03)
DOORS = [[22.8, 1, 5, 7.5], [50.9, 1, 5, 7.5], [80.3, 1, 6, 7.5], [18, 2, 6, 7.5]];
BAY = [35.5, 17, 4.5];              // ticket office bay: centre, width at the wall, depth (sheet 03)
BAYTOP = PLATE - OV * RISE - 0.7;   // bay walls stop under the main eave (the roof covers the bay)
BAYCEIL = BAYTOP - 0.6;

// service wing openings, [x, side, w, h, sill, block]  block 0 kitchen, 1 baggage + express
WWINS = [[100.9, 0, 2.9, WH, FLOOR + 3, 0], [106.6, 0, 2.9, WH, FLOOR + 3, 0], [112.9, 0, 2.9, WH, FLOOR + 3, 0],   // kitchen C x3, town
         [100.3, 1, 2.9, 4, FLOOR + 3.4, 0], [114, 1, 2.9, 4, FLOOR + 3.4, 0],                                  // pantry, store room F, track
         [20.1, 3, 2.9, WH, FLOOR + 3, 0],                                                                    // kitchen C to the pavilion
         [15.7, 2, 3, 5, 3.5, 1], [24.7, 2, 3, 5, 3.5, 1],                                                    // baggage room, pavilion end
         [174.8, 0, 3, 5, 3.5, 1],                                                                            // express G, town
         [15.6, 3, 2.7, 2.5, 7.5, 1], [24.1, 3, 2.7, 2.5, 7.5, 1]];                                           // express end (32 x 30)
// [x, side, w, h, type, block]  type 0 single, 1 double swing, 2 sliding (S.D. on the plan)
WDOORS = [[10.6, 3, 3, 7, 0, 0],                                                                              // kitchen 3'-0 x 7'-0 to the pavilion
          [155.9, 1, 6, 8.5, 2, 1], [158.9, 0, 6, 8.5, 2, 1],                                                  // baggage room, one each side
          [175.75, 1, 6, 8.5, 2, 1], [190.5, 1, 6, 8.5, 2, 1], [205.25, 1, 6, 8.5, 2, 1],                      // express, three track side
          [193.25, 0, 6, 8.5, 2, 1]];                                                                          // express, one town side
CHIMS = [[95.4, 19, 27.5], [97.5, 21.9, 24.5], [190, 20, 24.5]];   // lunch room, kitchen range (B-930), express (ESTIMATE tops)

// ---------------------------------------------------------------------
module face(B, x, side) on_face(B, x, side) children();
module win_cut(w, h, sill) translate([-ft(w / 2), ft(sill), -ft(1.5)]) cube([ft(w), ft(h), ft(2)]);
module door_cut(w, h, fl = FLOOR) translate([-ft(w / 2), ft(fl), -ft(1.5)]) cube([ft(w), ft(h + 1.3), ft(2)]);

// inside lining and casing round an opening (as Viroqua rev 3)
CAS = 0.45;
module ring(w, h, z0, grow, inset) translate([0, ft(z0)]) difference() {
    translate([-ft(w / 2 + grow), -ft(grow)]) square([ft(w + 2 * grow), ft(h + 2 * grow)]);
    translate([-ft(w / 2 - inset), ft(inset)]) square([ft(w - 2 * inset), ft(h - 2 * inset)]);
}
module win_trim(w, h, sill) {
    paint("sash") translate([0, 0, -ft(T + 0.06)]) linear_extrude(ft(T + 0.06)) ring(w, h, sill, 0, 0.1);
    paint("oak") translate([0, 0, -ft(T + 0.16)]) linear_extrude(ft(0.1)) ring(w, h, sill, CAS, 0);
    paint("oak") translate([-ft(w / 2 + CAS + 0.15), ft(sill - 0.12), -ft(T + 0.45)]) cube([ft(w + 2 * CAS + 0.3), ft(0.12), ft(0.4)]);
}
// outside window: glass, sash with muntins for the type
module win_out(w, h, sill, t) {
    window(w, h, sill);
    if (t == "A") paint("sash") for (dx = [-w / 2 + 2.85, w / 2 - 2.85]) translate([ft(dx) - ft(0.12), ft(sill), 0]) cube([ft(0.24), ft(h), ft(0.25)]);
    if (t == "B") paint("sash") translate([-ft(0.12), ft(sill), 0]) cube([ft(0.24), ft(h), ft(0.25)]);
}
// door at any floor level (the builder's door() uses FLOOR)
module door_at(w, h, fl, type) {
    translate([-ft(w) / 2, ft(fl), 0]) {
        paint("doors") cube([ft(w), ft(h), ft(0.15)]);
        paint("trim") {
            for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h + (type == 2 ? 0 : 1.4)), ft(0.25)]);
            translate([-ft(0.35), ft(h + (type == 2 ? 0 : 1.3)), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.3)]);
            if (type != 2) translate([ft(w) / 2 - ft(0.07), 0, 0]) cube([ft(0.14), ft(h), ft(0.25)]);
            if (type == 2) { translate([-ft(0.6), ft(h), 0]) cube([ft(w * 2 + 0.6), ft(0.3), ft(0.35)]);          // slide rail
                             for (k = [0, 1]) hull() { translate([k ? ft(w - 0.3) : 0, 0, ft(0.15)]) cube([ft(0.3), ft(0.3), ft(0.06)]);
                                                     translate([k ? 0 : ft(w - 0.3), ft(h - 0.3), ft(0.15)]) cube([ft(0.3), ft(0.3), ft(0.06)]); } }
        }
        if (type != 2) paint("glass") translate([0, ft(h + 0.2), 0]) cube([ft(w), ft(1), ft(0.08)]);
        if (type != 2) paint("glass") for (k = [0, 1]) translate([ft(k ? w * 0.55 : w * 0.1), ft(h * 0.5), -ft(0.02)]) cube([ft(w * 0.35), ft(h * 0.38), ft(0.04)]);
    }
}

// ---- curved steps up to a track-side or porch door (sheet 03: 1 ft treads, 3 risers) ----
module steps(B, x, side, w) {
    for (i = [0 : 2]) paint("foundation") {
        d = 3 - i;                                         // tread reach from the wall
        on_face(B, x, side) translate([0, ft(i * 0.5), 0]) rotate([-90, 0, 0])   // footprint in the wall's x and outward z
            linear_extrude(ft(0.5)) hull() {
                translate([-ft(w / 2 + 1.5), -ft(0.01)]) square([ft(w + 3), ft(0.01)]);
                for (s = [-1, 1]) translate([s * ft(w / 2 + 1.5 - 1.2), -ft(d - 1.2)]) circle(r = ft(1.2), $fn = 24);
            }
    }
}

// ---- main building: hollow walls with the openings cut ----
BPTS = let (w = BAY[1], d = BAY[2]) [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.7, d], [-w / 2 + d * 0.7, d]];
module bay_shape(grow = 0) offset(delta = ft(grow)) polygon([for (p = BPTS) [ft(p[0]), ft(p[1])]]);
module bay_faces() {
    x = BAY[0]; w = BAY[1]; d = BAY[2];
    ang = atan2(d, d * 0.7);
    translate([ft(x), ft(W + d - 0.1) + 0.01, 0]) rotate([90, 0, 180]) children(0);
    for (s = [-1, 1]) translate([ft(x + s * (w / 2 - d * 0.35)), ft(W - 0.1 + d / 2), 0])
        rotate([0, 0, -s * (90 - ang)]) translate([0, 0.02, 0]) rotate([90, 0, 180]) children(1);
}
BAY_FW = 3.8;                        // B-933 window D: one 44/34 in the bay front
BAY_SW = 2.9;                        // C windows in the bay sides
module op_bay() {
    x = BAY[0];
    paint("walls") difference() {
        translate([ft(x), ft(W - 0.1), ft(0.5)]) linear_extrude(ft(BAYTOP - 0.5)) bay_shape();
        translate([ft(x), ft(W - 0.1), ft(FLOOR)]) linear_extrude(ft(BAYCEIL - FLOOR)) bay_shape(-T);
        fbox(x - BAY[1] / 2 + T, W - 1, FLOOR, BAY[1] - 2 * T, 1.2, BAYCEIL - FLOOR);
        bay_faces() { win_cut(BAY_FW, WH, WS); win_cut(BAY_SW, WH, WS); }
    }
    paint("foundation") translate([ft(x), ft(W - 0.1), 0]) linear_extrude(ft(0.5)) bay_shape();
    paint("floor") translate([ft(x), ft(W - 0.1), ft(FLOOR - 0.2)]) linear_extrude(ft(0.2)) bay_shape(-T);
    if (SHOW_ROOF) paint("ceiling") translate([ft(x), ft(W - 0.1), ft(BAYCEIL)]) linear_extrude(ft(0.2)) bay_shape(-T);
    paint("trim") translate([ft(x), ft(W - 0.1), ft(BAYTOP - 0.4)]) linear_extrude(ft(0.4)) difference() { bay_shape(0.2); bay_shape(-0.1); }
    paint("trim") for (z = [[0.5, 0.4], [FLOOR + WAIN - 0.2, 0.35]]) translate([ft(x), ft(W - 0.1), ft(z[0])]) linear_extrude(ft(z[1])) difference() { bay_shape(0.15); bay_shape(-0.1); }
    bay_faces() { window(BAY_FW, WH, WS); window(BAY_SW, WH, WS); }
    bay_faces() { win_trim(BAY_FW, WH, WS); win_trim(BAY_SW, WH, WS); }
}
module main_walls() {
    paint("walls") difference() {
        fbox(0, 0, 0.5, L, W, PLATE - 0.5);
        fbox(T, T, FLOOR - 0.2, L - 2 * T, W - 2 * T, PLATE);
        for (o = WINS) let (s = win(o[2])) face(MAIN, o[0], o[1]) win_cut(s[0], s[1], s[2]);
        for (o = DOORS) face(MAIN, o[0], o[1]) door_cut(o[2], o[3]);
        fbox(BAY[0] - BAY[1] / 2 + 0.6, W - 1, FLOOR, BAY[1] - 1.2, 2, CEIL - FLOOR - 1);   // into the bay
        fbox(L - 1, 9.6, FLOOR, 2, 2.7, 7);                                                // lunch room to kitchen (B-930)
        fbox(L - 1, 26.6, FLOOR, 2, 2.7, 7);                                               // lunch room to pantry
    }
    paint("foundation") fbox(0, 0, 0, L, W, 0.5);
    paint("foundation") fbox(T, T, 0.5, L - 2 * T, W - 2 * T, FLOOR - 0.7);
    paint("floor") fbox(T, T, FLOOR - 0.2, L - 2 * T, W - 2 * T, 0.2);
    if (SHOW_ROOF) paint("ceiling") fbox(T, T, CEIL, L - 2 * T, W - 2 * T, 0.2);
    // outside trim: water table, wainscot band, frieze board under the eave, corner boards
    paint("trim") {
        for (z = [[0.5, 0.4], [FLOOR + WAIN - 0.2, 0.35], [PLATE - 1.9, 0.3]]) difference() {
            fbox(-0.15, -0.15, z[0], L + 0.3, W + 0.3, z[1]);
            fbox(0.01, 0.01, z[0] - 0.1, L - 0.02, W - 0.02, z[1] + 0.2);
            for (o = DOORS) face(MAIN, o[0], o[1]) door_cut(o[2] + 0.7, o[3]);
            fbox(BAY[0] - BAY[1] / 2, W - 0.5, 0, BAY[1], 1, PLATE - 2.5);
        }
        for (x = [-0.25, L - 0.15], y = [-0.25, W - 0.15]) fbox(x, y, 0.5, 0.4, 0.4, PLATE - 0.5);
    }
    for (o = WINS) let (s = win(o[2])) face(MAIN, o[0], o[1]) { win_out(s[0], s[1], s[2], o[2]); win_trim(s[0], s[1], s[2]); }
    for (o = DOORS) face(MAIN, o[0], o[1]) door(o[2], o[3], 1);
    for (o = DOORS) steps(MAIN, o[0], o[1], o[2]);
    op_bay();
}

// ---- porch at the waiting-room end ----
module porch() {
    // rev 2c (Tom): the 1912 photo shows the front columns in line with the side walls, not 6 ft in as on
    // sheet 03, and the gable carried out to the eaves - so the porch no longer looks narrower than the building
    CT = PLATE - OV * RISE - 1.2;                                       // underside of the eave beams
    paint("trim") for (y = [1, W - 1]) {                                // 2 x 2 ft paneled columns on pedestals (sheet 04)
        fbox(-PORCH, y - 1, 0, 2, 2, 0.6);
        fbox(-PORCH + 0.15, y - 0.85, 0.6, 1.7, 1.7, 3.6);
        fbox(-PORCH + 0.25, y - 0.75, 4.2, 1.5, 1.5, CT - 0.5 - 4.2);
        fbox(-PORCH - 0.1, y - 1.1, CT - 0.5, 2.2, 2.2, 0.5);
    }
    PB = PLATE - 1.4;                                                                          // porch ceiling, just under the hip at the columns
    paint("trim") for (y = [6, 30]) { fbox(-2, y - 1, 0, 2, 2, 0.6); fbox(-1.85, y - 0.85, 0.6, 1.85, 1.7, PB - 1.6); }   // piers at the end of the main building (B-938)
    for (y = [0, W - 0.75]) porch_truss(y, CT);                                                // B-937 end-canopy trusses, post to wall
    if (SHOW_ROOF) paint("ceiling") fbox(-PORCH, 0.75, PB - 0.05, PORCH, W - 1.5, 0.15);       // beaded porch ceiling
}

// B-937 (Oct 1911) "Truss for end canopy": 27'-2 span, 4'-4 1/2 deep, 3x12 chords (paired), 4x6 diagonals in
// 3'-6 panels, on 8x8 posts.  The intermediate-canopy truss on the same sheet was "not used".
module porch_truss(y, z0) paint("trim") {
    D = 4.375; Y = 0.75; x0 = -PORCH + 1; x1 = -0.2; n = 8; p = (x1 - x0) / n;
    fbox(x0 - 1, y, z0, x1 - x0 + 1.2, Y, 1);                       // bottom chord
    fbox(x0 - 1, y, z0 + D - 1, x1 - x0 + 1.2, Y, 1);               // top chord
    for (i = [0 : n - 1]) let (xa = x0 + i * p, xb = xa + p, up = (i % 2 == 0))
        hull() { fbox(up ? xa : xb - 0.5, y + 0.1, z0 + 0.5, 0.5, Y - 0.2, 0.3);
                 fbox(up ? xb - 0.5 : xa, y + 0.1, z0 + D - 0.8, 0.5, Y - 0.2, 0.3); }
    fbox(x1 - 0.4, y, z0, 0.4, Y, D);                               // end post at the wall
}

// ---- service wing ----
module wing_block(B, fl, wins, doors, bi) {
    x0 = B[0]; l = B[1]; y0 = B[2]; w = B[3];
    paint("walls") difference() {
        fbox(x0, y0, 0.3, l, w, WPLATE - 0.3);
        fbox(x0 + T, y0 + T, fl - 0.2, l - 2 * T, w - 2 * T, WPLATE + 1);
        for (o = wins) if (o[5] == bi) face(B, o[0], o[1]) win_cut(o[2], o[3], o[4]);
        for (o = doors) if (o[5] == bi) face(B, o[0], o[1]) door_cut(o[2], o[3], fl);
    }
    paint("foundation") fbox(x0, y0, 0, l, w, 0.3);
    paint("floor") fbox(x0 + T, y0 + T, fl - 0.2, l - 2 * T, w - 2 * T, 0.2);
    if (fl > 0.6) paint("foundation") fbox(x0 + T, y0 + T, 0.3, l - 2 * T, w - 2 * T, fl - 0.5);
    if (SHOW_ROOF) paint("ceiling") fbox(x0 + T, y0 + T, WCEIL, l - 2 * T, w - 2 * T, 0.2);
    paint("trim") {
        for (z = [[0.3, 0.4], [3.4, 0.3], [WPLATE - 1.6, 0.3]]) difference() {
            fbox(x0 - 0.15, y0 - 0.15, z[0], l + 0.3, w + 0.3, z[1]);
            fbox(x0 + 0.01, y0 + 0.01, z[0] - 0.1, l - 0.02, w - 0.02, z[1] + 0.2);
            for (o = doors) if (o[5] == bi) face(B, o[0], o[1]) door_cut(o[2] + 0.7, o[3], fl);
        }
        for (x = [x0 - 0.25, x0 + l - 0.15], y = [y0 - 0.25, y0 + w - 0.15]) fbox(x, y, 0.3, 0.4, 0.4, WPLATE - 0.3);
    }
    for (o = wins) if (o[5] == bi) face(B, o[0], o[1]) { window(o[2], o[3], o[4]); win_trim(o[2], o[3], o[4]); }
    for (o = doors) if (o[5] == bi) face(B, o[0], o[1]) door_at(o[2], o[3], fl, o[4]);
}
module pavilion_open() {
    paint("trim") for (y = [WY, WY + WW - 2]) {                                     // B-938: corner columns at the end of the pavilion,
        fbox(PX + PL - 2.2, y, 0, 2, 2, 0.6);  fbox(PX + PL - 2.0, y + 0.2, 0.6, 1.6, 1.6, WPLATE - 1.6);   // pilasters on the kitchen wall
        fbox(PX + PL - 2.3, y - 0.1, WPLATE - 1.4, 2.2, 2.2, 0.4);
        fbox(PX, y + 0.2, 0, 1, 1.6, WPLATE - 1.0);
    }
    paint("trim") for (y = [WY, WY + WW - 1]) fbox(PX, y, WPLATE - 1.0, PL, 1, 1);      // beams
    paint("foundation") fbox(PX, WY, 0, PL, WW, 0.2);                                  // concrete floor
    if (SHOW_ROOF) paint("ceiling") fbox(PX, WY, WPLATE - 0.05, PL, WW, 0.15);
}
// gable end at the express end: vertical boards and three 28 x 20 gable windows (B-938)
module express_gable() {
    x = EX + EL;  run = WW / 2;
    paint("walls") translate([ft(x - 0.5), ft(WY), ft(WPLATE)]) rotate([90, 0, 90]) linear_extrude(ft(0.5))
        polygon([[0, 0], [ft(WW), 0], [ft(run), ft(WRISE * run)]]);
    paint("trim") for (dy = [-9, -4.5, 0, 4.5, 9]) let (h = WRISE * (run - abs(dy)))
        fbox(x - 0.05, WY + run + dy - 0.15, WPLATE, 0.2, 0.3, h - 0.3);
    paint("glass") for (dy = [-2.5, 0, 2.5]) fbox(x + 0.02, WY + run + dy - 1.1, WPLATE + 3.6, 0.06, 2.2, 1.6);
    paint("sash") fbox(x + 0.03, WY + run - 3.9, WPLATE + 3.3, 0.12, 7.8, 0.3);
    paint("sash") fbox(x + 0.03, WY + run - 3.9, WPLATE + 5.3, 0.12, 7.8, 0.3);
}

// ---- porch front gable (Tom's photo, about 1912): tie beam on the columns, vertical boards above,
//      a SAVANNA name board.  Board and letter sizes ESTIMATE from the photo.
module porch_gable() {
    PB = PLATE - 1.4;
    x = -PORCH - 0.6;
    EV = PLATE - OV * RISE;                                                             // eave line
    paint("walls") translate([ft(x), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(0.4))   // boarded gable, eave to eave (rev 2c)
        polygon([[ft(-OV + 0.3), ft(EV)], [ft(W + OV - 0.3), ft(EV)], [ft(W / 2), ft(PLATE + RISE * W / 2 - 0.6)]]);
    paint("trim") {
        fbox(x - 0.3, -OV + 0.3, EV - 1.2, 1, W + 2 * OV - 0.6, 1.2);                  // tie beam across the full gable
        for (dy = [-20, -16, -12, -8, -4, 0, 4, 8, 12, 16, 20]) let (h = PLATE + RISE * (W / 2 - abs(dy)) - EV - 1)
            if (h > 0.5) fbox(x - 0.15, W / 2 + dy - 0.2, EV, 0.2, 0.4, h);                // battens
        fbox(x - 0.35, W / 2 - 7, PB + 2.2, 0.3, 14, 2.2);                                 // name board
        fbox(x - 0.25, W / 2 - 4.3, PB + 5.0, 0.25, 8.6, 0.3);  fbox(x - 0.25, W / 2 - 4.3, PB + 7.0, 0.25, 8.6, 0.3);  // gable window frame
    }
    paint("glass") for (dy = [-2.75, 0, 2.75]) fbox(x - 0.1, W / 2 + dy - 1.17, PB + 5.3, 0.06, 2.33, 1.67);   // three 28 x 20 (B-938)
    paint("walls") translate([ft(x - 0.36), ft(W / 2), ft(PB + 2.6)]) rotate([90, 0, -90])
        linear_extrude(ft(0.1)) text("SAVANNA", size = ft(1.4), font = "Liberation Sans:style=Bold", halign = "center");
    paint("trim") for (s = [0, 1]) hull() {                                              // knee braces, column out to the beam end
        fbox(x + 0.1, s ? W - 0.1 : -0.1, EV - 3.4, 0.6, 0.2, 0.2);
        fbox(x + 0.1, s ? W + OV - 1.2 : -OV + 1.0, EV - 1.3, 0.6, 0.2, 0.1);
        fbox(x + 0.1, s ? W - 0.1 : -0.1, EV - 1.3, 0.6, 0.2, 0.1);
    }
}

// ---- roofs ----
module roofs() {
    // main roof (rev 1b, Tom's as-built photo): a front GABLE over the porch, ridge along x, running back
    // into a HIP at the lunch-room end.  Same eave and pitch, so from the track side it reads as one roof
    // (as on sheet 04).
    roof(0, L, 0, W, PLATE, RISE, 0, OV);                       // hip over the main building
    roof(-PORCH - 1, PORCH + 1 + 60, 0, W, PLATE, RISE, 1, OV); // gable from the porch front to past mid-building
    porch_gable();
    // service wing: one gable roof, ridge along x (kitchen to express end)
    roof(KX, 119, WY, WW, WPLATE, WRISE, 1, WOV);
    // carry the wing roof back under the main hip so the two meet in a valley (rev 2b, Tom: open roof end at the
    // lunch-room end); kept above the lunch-room ceiling so nothing shows inside
    paint("roof") intersection() {
        roof_solid(KX - 14, 15, WY - WOV, WW + 2 * WOV, WPLATE - WOV * WRISE, WRISE, 1);
        fbox(KX - 14, -10, CEIL + 0.3, 15, W + 20, 20);
    }
    // brackets (lookouts) under the eaves
    paint("trim") {
        soffit = PLATE - OV * RISE - 0.6;
        for (x = [-PORCH + 1 : 6 : L - 1], s = [0, 1]) translate([ft(x), s ? ft(W) : 0, ft(soffit - 1.4)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.8, 1.4);
        wsoff = WPLATE - WOV * WRISE - 0.6;
        for (x = [KX + 3 : 5 : KX + 118], s = [0, 1]) translate([ft(x), s ? ft(WY + WW) : ft(WY), ft(wsoff - 1.2)]) rotate([0, 0, s ? 0 : 180]) bracket(WOV * 0.8, 1.2);
    }
    for (c = CHIMS) paint("chimney") { fbox(c[0] - 1, c[1] - 1.2, 10, 2, 2.4, c[2] - 10); fbox(c[0] - 1.2, c[1] - 1.4, c[2] - 0.6, 2.4, 2.8, 0.6); }
    paint("metal") translate([ft(160), ft(WY + WW / 2), ft(22.6)]) { cylinder(r = ft(1), h = ft(1.6), $fn = 16); translate([0, 0, ft(1.6)]) cylinder(r1 = ft(1.4), r2 = ft(0.2), h = ft(1), $fn = 16); }   // 24 in ventilator
}

// ---------------------------------------------------------------------
// INTERIOR (sheet 03).  Rooms, x from the end wall, y from the town side:
//   general waiting 0.5-28.3 | women's rest 28.3-35.1 (y 0.5-12.6) | women's toilet 35.1-40.4 |
//   men's toilet 40.4-50 (y to 12.6) | passage 28.3-50, y 12.6-19.5 | office 28.3-43.4, y 19.5-36 + bay |
//   conductors 43.4-50, y 19.5-28 | smoking 50-67.1 | lunch 67.1-95.5
// ---------------------------------------------------------------------
PT = 0.4;
IW = 5;                                         // inside wainscot height (vertical boards, sheet 05)
module wall_x(x, y0, y1) fbox(x - PT / 2, y0, FLOOR, PT, y1 - y0, CEIL - FLOOR);
module wall_y(y, x0, x1) fbox(x0, y - PT / 2, FLOOR, x1 - x0, PT, CEIL - FLOOR);
module dcut_x(x, y, w = 3, h = 7) fbox(x - 1, y - w / 2, FLOOR, 2, w, h);
module dcut_y(x, y, w = 3, h = 7) fbox(x - w / 2, y - 1, FLOOR, w, 2, h);
module partitions() {
    paint("plaster") difference() {
        union() {
            wall_x(28.3, T, W - T);                         // waiting room | women's, passage, office
            wall_x(50, T, W - T);                           // passage, conductors | smoking
            wall_x(67.1, T, W - T);                         // smoking | lunch
            wall_y(12.6, 28.3, 50);                         // rest rooms | passage
            wall_x(35.1, T, 12.6);  wall_x(40.4, T, 12.6);
            wall_y(19.5, 28.3, 50);                         // passage | office, conductors
            wall_x(43.4, 19.5, W - T);                      // office | conductors
            wall_y(28, 43.4, 50);
        }
        dcut_x(28.3, 16, 5, 8);                             // waiting room to passage (wide opening)
        dcut_x(28.3, 25.5, 2.5, 2.6);                       // ticket window to the waiting room (raised below)
        dcut_x(50, 16, 5, 8);                               // passage to smoking room
        dcut_x(67.1, 22, 5, 7.5);                           // smoking to lunch (double swing)
        dcut_y(31.5, 12.6);  dcut_y(37.7, 12.6, 2.7);  dcut_y(45, 12.6);      // women's rest, women's toilet, men's toilet
        for (dx = [-3.9, 0, 3.9]) fbox(36 + dx - 1.75, 19.5 - 1, FLOOR + 3.6, 3.5, 2, 3.5);   // B-939: three 42 x 42 ticket windows
        dcut_y(46.7, 19.5, 2.7);                            // conductors' door
        dcut_x(43.4, 32, 2.7);                              // office to conductors
    }
    paint("plaster") fbox(28.3 - 1, 25.5 - 1.25, FLOOR, 2, 2.5, 3.6);   // under the waiting-room ticket window
    // vertical board wainscot, 5 ft, round every room (outside walls and partitions) - a skin on each face
    paint("oak") difference() {
        union() {
            fbox(T, T, FLOOR, L - 2 * T, W - 2 * T, IW);
            for (x = [28.3, 50, 67.1]) fbox(x - PT / 2 - 0.06, T, FLOOR, PT + 0.12, W - 2 * T, IW);
            fbox(28.3, 12.6 - PT / 2 - 0.06, FLOOR, 21.7, PT + 0.12, IW);  fbox(28.3, 19.5 - PT / 2 - 0.06, FLOOR, 21.7, PT + 0.12, IW);
        }
        fbox(T + 0.06, T + 0.06, FLOOR - 0.1, L - 2 * T - 0.12, W - 2 * T - 0.12, IW + 1);
        for (o = DOORS) face(MAIN, o[0], o[1]) door_cut(o[2], o[3]);
        fbox(BAY[0] - BAY[1] / 2 + 0.6, W - 1, FLOOR, BAY[1] - 1.2, 2, CEIL);
        fbox(L - 1, 9.6, FLOOR, 2, 2.7, 7);  fbox(L - 1, 26.6, FLOOR, 2, 2.7, 7);
        dcut_x(28.3, 16, 5, 8);  dcut_x(50, 16, 5, 8);  dcut_x(67.1, 22, 5, 7.5);
    }
    paint("oak") difference() {                                    // the same on the partitions (both faces)
        union() { for (x = [28.3, 50, 67.1]) fbox(x - PT / 2 - 0.06, T, FLOOR, PT + 0.12, W - 2 * T, IW);
                  for (y = [12.6, 19.5]) fbox(28.3, y - PT / 2 - 0.06, FLOOR, 21.7, PT + 0.12, IW); }
        for (x = [28.3, 50, 67.1]) fbox(x - PT / 2, T - 0.1, FLOOR - 0.1, PT, W, IW + 1);
        for (y = [12.6, 19.5]) fbox(28.2, y - PT / 2, FLOOR - 0.1, 22, PT, IW + 1);
        dcut_x(28.3, 16, 5, 8);  dcut_x(28.3, 25.5, 2.5, 6);  dcut_x(50, 16, 5, 8);  dcut_x(67.1, 22, 5, 7.5);
        dcut_y(31.5, 12.6);  dcut_y(37.7, 12.6, 2.7);  dcut_y(45, 12.6);  for (dx = [-3.9, 0, 3.9]) fbox(36 + dx - 1.75, 19.5 - 0.5, FLOOR + 3.6, 3.5, 1, 3.5);
    }
    // B-940 wainscot cap: moulded rail 3 in. proud on top of the 5 ft boarding, round the outside walls
    paint("oak") difference() {
        fbox(T + 0.06, T + 0.06, FLOOR + IW - 0.05, L - 2 * T - 0.12, W - 2 * T - 0.12, 0.3);
        fbox(T + 0.31, T + 0.31, FLOOR, L - 2 * T - 0.62, W - 2 * T - 0.62, CEIL);
        for (o = DOORS) face(MAIN, o[0], o[1]) door_cut(o[2], o[3]);
        fbox(BAY[0] - BAY[1] / 2 + 0.6, W - 1, FLOOR, BAY[1] - 1.2, 2, CEIL);
        fbox(L - 1, 9.6, FLOOR, 2, 2.7, 7);  fbox(L - 1, 26.6, FLOOR, 2, 2.7, 7);
    }
    // plaster lining above the wainscot (inside of the outside walls)
    paint("plaster") difference() {
        fbox(T, T, FLOOR + IW, L - 2 * T, W - 2 * T, CEIL - FLOOR - IW);
        fbox(T + 0.05, T + 0.05, FLOOR, L - 2 * T - 0.1, W - 2 * T - 0.1, CEIL);
        for (o = WINS) let (s = win(o[2])) face(MAIN, o[0], o[1]) win_cut(s[0], s[1], s[2]);
        for (o = DOORS) face(MAIN, o[0], o[1]) door_cut(o[2], o[3]);
        fbox(BAY[0] - BAY[1] / 2 + 0.6, W - 1, FLOOR, BAY[1] - 1.2, 2, CEIL);
    }
    paint("oak") { fbox(28.3 - 0.6, 25.5 - 1.5, FLOOR + 3.6, 1.2, 3, 0.15); }  // ticket shelf (waiting room)
    ticket_front();
}

// B-939 (Jan 1912) ticket window: three 42 x 42 sash of Syenite (obscure) glass over a counter 3'-7 up on
// brackets, 1'-2 deep outside and 1'-0 inside with a drawer, cornice at about 13'-4 (drawn straight here;
// the drawing sets the two outer sash on 45-degree flanks)
module ticket_front() {
    y = 19.5;
    paint("oak") {
        fbox(36 - 6, y - PT / 2 - 1.15, FLOOR + 3.55, 12, 1.15, 0.15);     // counter, passage side
        fbox(36 - 6, y + PT / 2, FLOOR + 3.55, 12, 1.0, 0.15);             // counter, office side
        for (dx = [-5.5, -1.95, 1.95, 5.5]) { fbox(36 + dx - 0.1, y - PT / 2 - 0.9, FLOOR + 2.6, 0.2, 0.9, 0.95);   // brackets
                                              fbox(36 + dx - 0.1, y + PT / 2, FLOOR + 2.6, 0.2, 0.8, 0.95); }
        for (dx = [-5.85, -2.05, 1.85, 5.65]) fbox(36 + dx, y - PT / 2 - 0.1, FLOOR + 3.6, 0.2, PT + 0.2, 3.5);   // mullions
        fbox(36 - 6, y - PT / 2 - 0.25, FLOOR + 7.1, 12, PT + 0.5, 0.5);   // head and cornice
        fbox(36 - 6.2, y - PT / 2 - 0.4, FLOOR + 7.6, 12.4, PT + 0.8, 0.25);
    }
    paint("glass") for (dx = [-3.9, 0, 3.9]) fbox(36 + dx - 1.75, y - 0.03, FLOOR + 4.4, 3.5, 0.06, 2.7);   // sash, wicket open below
}

// ---- furniture ----
module bench2(x0, y0, len, dir) paint("oak") {           // double-sided bench (back to back), dir 0 along x, 1 along y
    if (dir == 1) { fbox(x0, y0, FLOOR + 1.4, 3, len, 0.15); fbox(x0 + 1.4, y0, FLOOR + 1.4, 0.2, len, 1.6);
                    for (y = [y0 + 0.3 : 3 : y0 + len]) fbox(x0 + 0.3, y, FLOOR, 2.4, 0.15, 1.4); }
    else          { fbox(x0, y0, FLOOR + 1.4, len, 3, 0.15); fbox(x0, y0 + 1.4, FLOOR + 1.4, len, 0.2, 1.6);
                    for (x = [x0 + 0.3 : 3 : x0 + len]) fbox(x, y0 + 0.3, FLOOR, 0.15, 2.4, 1.4); }
}
module radiator(x, y, len, dir) paint("metal")
    if (dir == 0) fbox(x - len / 2, y, FLOOR, len, 0.7, 3); else fbox(x, y - len / 2, FLOOR, 0.7, len, 3);
module stool(x, y) paint("metal") translate([ft(x), ft(y), ft(FLOOR)]) {
    cylinder(r = ft(0.12), h = ft(2.4), $fn = 8);
    translate([0, 0, ft(2.4)]) cylinder(r = ft(0.65), h = ft(0.2), $fn = 16);
}
module lunch_counter() {
    // U-shaped counter (sheet 03): outside about x 78-91, y 3.8-26.7, open on the kitchen side
    x0 = 78; x1 = 91; y0 = 3.8; y1 = 26.7; D = 2.2;
    paint("oak") difference() {
        translate([ft(x0), ft(y0), ft(FLOOR)]) linear_extrude(ft(3.4)) offset(r = ft(2.5), $fn = 24) offset(delta = -ft(2.5))
            square([ft(x1 - x0), ft(y1 - y0)]);
        translate([ft(x0 + D), ft(y0 + D), ft(FLOOR - 0.1)]) linear_extrude(ft(4)) offset(r = ft(0.5), $fn = 16) offset(delta = -ft(0.5))
            square([ft(x1 - x0 - 2 * D), ft(y1 - y0 - 2 * D)]);
        fbox(x1 - D - 0.5, 8.5, FLOOR - 0.1, D + 1, 5.5, 4);           // gap toward the kitchen door
    }
    paint("plaster") translate([ft(x0 - 0.1), ft(y0 - 0.1), ft(FLOOR + 3.4)]) linear_extrude(ft(0.12)) difference() {     // marble top
        offset(r = ft(2.6), $fn = 24) offset(delta = -ft(2.6)) square([ft(x1 - x0 + 0.2), ft(y1 - y0 + 0.2)]);
        translate([ft(D), ft(D)]) square([ft(x1 - x0 - 2 * D + 0.2), ft(y1 - y0 - 2 * D + 0.2)]);
        translate([ft(x1 - x0 - D - 0.4), ft(8.5 - y0)]) square([ft(D + 1), ft(5.5)]);
    }
    paint("metal") fbox(83, 9, FLOOR, 3, 10, 3.2);                     // back counter: coffee urns, steam table (ESTIMATE)
    for (x = [x0 + 1.2 : 2.3 : x1 - 1]) { stool(x, y0 - 1.3); stool(x, y1 + 1.3); }
    for (y = [y0 + 1.5 : 2.3 : y1 - 1]) stool(x0 - 1.3, y);
    for (y = [y0 + 1.5 : 2.3 : 7.5]) stool(x1 + 1.3, y);
    for (y = [15 : 2.3 : y1 - 1]) stool(x1 + 1.3, y);
}
module furniture() {
    // general waiting room: three double benches on the town half, two on the track half (sheet 03)
    for (x = [4.3, 11.3, 18.7]) bench2(x, 3.2, 9.6, 1);
    for (x = [5.1, 13.9]) bench2(x, 17.6, 11.2, 1);
    radiator(10.33, T + 0.2, 4, 0); radiator(10.5, W - T - 0.9, 4, 0); radiator(T + 0.2, 18, 3.5, 1);
    // smoking room: three double benches along x (sheet 03)
    for (y = [5.2, 20.5, 28.5]) bench2(54.4, y, 11.8, 0);
    radiator(58.6, T + 0.2, 4, 0);
    // ticket office: curved counter in the bay (as a straight desk), ticket case, safe
    paint("oak") { fbox(29.5, 20.5, FLOOR, 1.5, 9, 3.4); fbox(30, 33.5, FLOOR, 12, 2, 2.6); fbox(37, 20.3, FLOOR, 5.5, 2, 6.5); }
    paint("metal") fbox(40.8, 25, FLOOR, 2, 2, 3.5);
    // conductors' room: table
    paint("oak") fbox(45, 21.5, FLOOR + 2.4, 4, 3, 0.15);
    // women's rest room: settee; toilets: stall partitions
    bench2(29, 1, 5.5, 0);
    paint("oak") { for (x = [37.7, 43.6, 46.8]) fbox(x, T, FLOOR + 0.8, 0.12, 4.5, 6); }
    paint("plaster") { for (x = [36, 38.6, 41.5, 44.6, 47.8]) fbox(x, 1.2, FLOOR, 1.6, 2, 1.4); }    // fixtures (ESTIMATE places)
    // lunch room: the U counter and stools, cigar and cashier counter by the track door
    lunch_counter();
    paint("oak") fbox(68.2, 26, FLOOR, 2.2, 6, 3.4);
    paint("glass") fbox(68.3, 26.1, FLOOR + 3.4, 2, 5.8, 1);
    radiator(81.3, T + 0.2, 4, 0);
    // kitchen (sheet 03 upper plan): range, steam table, sink, serving table, refrigerator
    paint("metal") { fbox(104, 12, WFL_K, 3, 5.5, 2.8); fbox(108.3, 12.5, WFL_K, 1.6, 5, 2.8); }        // range, sink
    paint("oak") { fbox(100, 12, WFL_K, 3, 5.5, 2.8); fbox(101, 7.6, WFL_K, 5.5, 2.2, 2.8);            // steam table, serving table
                   fbox(KX + 7.6, WY + WW - 7.6, WFL_K, 6.4, 6.4, 7.5); }                              // refrigerator (B-930)
    // baggage and express: trucks and a scale (ESTIMATE)
    paint("oak") { fbox(150, 20, WFLOOR, 4, 8, 2.2); fbox(185, 15, WFLOOR, 4, 8, 2.2); fbox(204, 21, WFLOOR, 4, 8, 2.2); }
    paint("metal") fbox(162, 12, WFLOOR, 3, 3, 0.4);
}

// ---------------------------------------------------------------------
module savanna() {
    main_walls();
    porch();
    paint("platform") { fbox(-PORCH - 6, -6, -0.2, L + PORCH + 125, 6, 0.2); fbox(-PORCH - 6, W, -0.2, L + PORCH + 125, 24, 0.2);
                        fbox(-PORCH - 6, 0, -0.2, PORCH + 6, W, 0.2); }   // platforms and porch floor (ESTIMATE)
    wing_block(KIT, WFL_K, WWINS, WDOORS, 0);
    pavilion_open();
    wing_block(BAG, WFLOOR, WWINS, WDOORS, 1);
    // partition baggage | express
    paint("plaster") fbox(EX - 0.2, WY + T, WFLOOR, 0.4, WW - 2 * T, WCEIL - WFLOOR);   // solid (B-930)
    // kitchen partitions: pantry, refrigerator, store room along the town side (sheet 03 upper plan, ESTIMATE orientation)
    paint("plaster") difference() {
        union() { fbox(KX + T, WY + WW - 9, WFL_K, KL - 2 * T, 0.4, WCEIL - WFL_K);
                  for (x = [KX + 7, KX + 14.5]) fbox(x, WY + WW - 9, WFL_K, 0.4, 8.5, WCEIL - WFL_K); }
        fbox(KX + 9.5, WY + WW - 9.5, WFL_K, 2.7, 1.4, 7);                     // sash door 2'-8 x 7'-0 to the hall
    }
    if (SHOW_ROOF) { roofs(); express_gable(); }
    if (INTERIOR) { partitions(); furniture(); }
}
savanna();
