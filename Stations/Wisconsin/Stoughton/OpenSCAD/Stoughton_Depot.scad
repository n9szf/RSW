// =====================================================================
//  MILWAUKEE ROAD - STOUGHTON, WIS. PASSENGER STATION  (AS BUILT 1913)
//  HAND-BUILT 26 Nov 2026 - do not let the album generator overwrite this file.
//  Source: Album of Depot Plans 1919, sheet 106 "Passenger Station, Stoughton Wis,
//  built in 1913" (drawn Chicago Apr 11 1919, scale 1/16 in = 1 ft).  Private
//  reference (in copyright): Research Library / RSW / Stations / Standard depots.
//  532 E. Main St., Stoughton (south end faces Main St.; tracks run north-south
//  on the EAST side; town / driveway side is west).
//
//  BASE ERA: 1913 as built (Tom 26 Nov 2026).  Remodels of 1923 and 1945 and the
//  1990 restoration are NOT modelled (see Notes / Stoughton_research_2026-11-26.md).
//
//  KNOWN (written on the sheet): 129 ft 5 in overall incl. 27 ft 5 in pavilion;
//    27 ft 6 in wide; waiting room 37 ft 0 (room 26 x 36 ft 6); ticket office
//    18 ft 10 (room 18 ft 6 x 17); smoking + baggage 46 ft 2 (smoking 20 x 26,
//    baggage 23 ft 6 x 26); cement plaster walls, brick base and corners,
//    shingle-tile roof, composition roof on the pavilion, columns of brick and
//    cement plaster.
//  SCALED from the sheet (about 11.6 px per ft at 2560 px; +/- 0.5 ft):
//    wall plate 13.5 ft, main ridge 24.5 ft, track-side gable peak 22 ft,
//    pavilion beam 12.5 ft, window sill 4.4 ft and head 10.8 ft, belt at 3.7 ft,
//    chimney tops 26.6 ft, ventilator tops 28 ft; opening centres along the track.
//  FROM PHOTOS (2007-2024, see reference/Station photos web/Stoughton/index.csv):
//    cream stucco, maroon-brown trim, base band and belt course, reddish-brown
//    roof shingles, pavilion piers of brown brick with cream plaster blocks.
//    D. Kalland (Historical Society): the 1990 restoration kept the original
//    colours, so the photo colours are used for 1913.
//  ESTIMATE: town-side (west) openings (not drawn on the sheet - only the plan),
//    eave overhang 2.5 ft, cross-gable on the town side (assumed none),
//    pavilion roof pitch, bracket spacing, exact colours.
//
//  Builder: ../../../_common/rsw_depot.scad (feet; x along the track from the
//  south / pavilion end, y = 0 town side, track side +y).  SCALE 29 G, 48 O, 87 HO.
//  Rev 3 (10 Dec 2026): interior from the sheet-106 floor plan - SHOW_INTERIOR (off by default, so the
//  prints are unchanged), SHOW_CEILING, SHOW_ROOF.  Stoughton_Depot_inside.scad = roof and ceiling off (G).
//  Rev 2 (10 Dec 2026, TDQ-664): print parts for G, O and HO - open Stoughton_Depot_G / _O / _HO.scad.
//  SHOW: "all" or a print part name; LIST = true echoes the parts and section counts;
//  PRINTER "P1S" (256 mm bed) or "GIGA" (OrangeStorm Giga); TILE = section number.
//  Parts: building_walls (open ring of 2.4 mm walls to the plate, bay, trim), building_roof (lifts off: roof, gables,
//  cross gable, chimneys, ventilators), pavilion_piers, pavilion_roof, platform.  NOT test-printed yet.
// =====================================================================
SCALE = 29;   // set by the _G / _O / _HO files
// interior paints (not in the shared builder) - declared before the include so PAINTS below can see them.
// No interior photos found: all ESTIMATE (1913 practice: wood floors, plaster walls, oak benches and trim).
COL_FLOOR = "#A57C52";   // fir / maple floor
COL_PLAST = "#E6DCC4";   // plaster walls and ceilings
COL_WOOD  = "#7A4E2C";   // oak benches, counters, inside doors
COL_LAMP  = "#F2E6B8";
COL_PORC  = "#ECECE6";   // toilets and basins
COL_IRON  = "#3A3836";   // stoves, stove pipe, baggage scale
include <../../../_common/rsw_depot.scad>
DEPOT_INTERIOR = false;   // this station draws its own interior (builder interiors added 13 Dec 2026)

// colours (photos 2007-2024, restoration said to match original)
COL_STUC  = "#D6CBB4";   // cream cement plaster
COL_TRIM  = "#6E4547";   // maroon-brown trim, base band, belt, fascia
COL_BRICK = "#6E4A3A";   // brown brick piers and chimneys
COL_ROOF  = "#5E4038";   // reddish-brown shingle tile
COL_FOUND = "#8A7766";
COL_SASH  = "#6E4547";
COL_DOOR  = "#5A3A2C";
FLOOR = 1.5;
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["floor", COL_FLOOR], ["plaster", COL_PLAST], ["wood", COL_WOOD],
          ["lamp", COL_LAMP], ["porcelain", COL_PORC], ["iron", COL_IRON]];

SHOW    = "all";
LIST    = false;
PRINTER = "P1S";     // P1S (256 mm bed) or GIGA (OrangeStorm Giga)
TILE    = 0;         // section number of a print part
SHOW_INTERIOR = false;   // rooms from the floor plan (for the headset and renders, not for printing)
SHOW_CEILING  = true;    // turn off to look down into the rooms
SHOW_ROOF     = true;

L_MAIN = 102.0;   // 129 ft 5 in less 27 ft 5 in pavilion
W      = 27.5;
PLATE  = 13.5;
X0     = 27.42;   // south wall of the building (pavilion is x 0 .. 27.42)

// pavilion pier: brown brick with cream plaster blocks
module pier(xc, yc) {
    s = 2.2; h = 11.5;
    paint("brick") fbox(xc - s / 2, yc - s / 2, 0, s, s, h);
    paint("stucco") for (z = [1.2 : 1.1 : h - 1.5]) fbox(xc - s / 2 - 0.05, yc - s / 2 - 0.05, z, s * 0.55, s + 0.1, 0.5);
    paint("stucco") fbox(xc - s / 2 - 0.2, yc - s / 2 - 0.2, h, s + 0.4, s + 0.4, 0.5);   // cap
    paint("trim")   fbox(xc - s / 2 - 0.2, yc - s / 2 - 0.2, 0, s + 0.4, s + 0.4, 0.8);   // base
}

// The builder's axes are mirror-handed for this plan: seen from the track the sheet
// shows the pavilion on the LEFT (south), so the whole station is mirrored in x by place().
// Model x = 0 is the NORTH (baggage) end; data below is still measured from the south.
L_ALL = 129.42;
WINS = [// track side (east)
                [36.7, 1, 7.9, 6.4, 4.4], [48.9, 1, 8, 6.4, 4.4], [97.5, 1, 8, 6.4, 4.4],
                // town side (west) - ESTIMATE from the plan
                [33.5, 0, 5.5, 6.4, 4.4], [45.9, 0, 5.5, 6.4, 4.4], [58.0, 0, 5.5, 6.4, 4.4],
                [69.0, 0, 3, 2.5, 8.0], [76.5, 0, 3, 2.5, 8.0],
                [90.0, 0, 3.5, 6.4, 4.4], [100.0, 0, 3.5, 6.4, 4.4],
                // south end (under the pavilion): triple window
                [13.75, 2, 8, 6.4, 4.4],
                // north end: two small windows (sheet, north-end elevation)
                [9.5, 3, 2.5, 3, 7.5], [18.0, 3, 2.5, 3, 7.5]];
DOORS = [[60.2, 1, 5.9, 7.2, 1], [87.6, 1, 5.7, 7.2, 1], [115.0, 1, 5.8, 8.2, 1],   // track side
                // town side: baggage door (plan); Rev 3 dropped the ESTIMATE door at 64 ft - the plan has the toilets there
                [115.3, 0, 5.8, 8.2, 1]];
BLK0 = [X0, L_MAIN, 0, W];

module shell_s() {
depot(blocks = [[X0, L_MAIN, 0, W, PLATE, 0.80, 1, 2.5, 1],          // main block, gable ends N and S
                [61.5, 24.6, 13.75, 13.75, PLATE, 0.69, 2, 2.5, 1]], // track-side cross gable over the ticket bay
      pavs   = [[0, X0, 0, W, 12.5, 0.15, 0, 3, 2, 2]],              // open pavilion, low hip, composition roof
      wins   = WINS,
      doors  = DOORS,
      bays   = [[73.8, 1, 13, 3.5]],
      chims  = [[65.3, 13.75, 26.6], [103.3, 13.75, 26.6]],
      plat   = [-5, 140, 14, 0.8]);

// ---- Stoughton details the shared builder does not draw ----------------------
// maroon-brown base band (grade to 3.7 ft) and belt course at the window sills
paint("trim") {
    fbox(X0 - 0.15, -0.15, 0.5, L_MAIN + 0.3, W + 0.3, 3.2);
    fbox(X0 - 0.15, -0.15, 4.1, L_MAIN + 0.3, W + 0.3, 0.3);
    fbox(X0 - 0.15, -0.15, PLATE - 1.3, L_MAIN + 0.3, W + 0.3, 0.35);   // frieze band under the eave
}
// brick corner pilasters on the main block ("BRICK" on the sheet)
paint("brick") for (x = [X0 - 0.3, X0 + L_MAIN - 1.2], y = [-0.3, W - 1.2]) fbox(x, y, 0.5, 1.5, 1.5, PLATE - 1.6);

// pavilion piers: brown brick with cream plaster blocks, set on the builder's post spots
for (xc = [0.8, 26.62], yc = [0.8, 26.7]) pier(xc, yc);

// pavilion brackets under the wide eave (photos)
paint("trim") for (x = [2 : 4 : 26], s = [0, 1])
    translate([ft(x), s ? ft(W) : 0, ft(10.2)]) rotate([0, 0, s ? 0 : 180]) rotate([90, 0, 90])
        linear_extrude(ft(0.35)) polygon([[0, 0], [0, ft(2.3)], [ft(2.6), ft(2.3)], [ft(0.4), ft(0.3)]]);

// ridge ventilators (round, capped)
paint("trim") for (x = [43.3, 84.2]) translate([ft(x), ft(W / 2), ft(23.5)]) {
    cylinder(r = ft(0.9), h = ft(3.2), $fn = 24);
    translate([0, 0, ft(3.2)]) cylinder(r1 = ft(1.4), r2 = ft(0.2), h = ft(1.3), $fn = 24);
}
}   // end shell_s (south coordinates)

// ---- interior (Rev 3) ---------------------------------------------------------------
// Rooms from the sheet-106 floor plan (scaled: x = (px - 182) / 5.86, y = (py - 372) / 5.67 on the
// 1300 px copy).  General waiting 27.4-64.4; women / men toilets and the passage 64.4-82.4 (town
// side), ticket office behind them with its bay; smoking room 82.4-102.9; coal bin and baggage room
// 102.9-129.4.  ESTIMATE: ceiling height, ticket-office door and desk, toilet fittings, lamps, colours.
IW = 0.75;        // outside wall thickness when the building is hollowed for the interior
PT = 0.4;         // partition thickness
CEIL = 12.5;      // ceiling height above grade, ESTIMATE (plate 13.5)
DOOR_H = 7.3;
module wall_x(x, y0, y1, gaps = []) difference() {
    fbox(x - PT / 2, y0, FLOOR, PT, y1 - y0, CEIL - FLOOR);
    for (g = gaps) fbox(x - 1, g[0], FLOOR - 0.1, 2, g[1] - g[0], DOOR_H + 0.1);
}
module wall_y(y, x0, x1, gaps = []) difference() {
    fbox(x0, y - PT / 2, FLOOR, x1 - x0, PT, CEIL - FLOOR);
    for (g = gaps) fbox(g[0], y - 1, FLOOR - 0.1, g[1] - g[0], 2, DOOR_H + 0.1);
}
BAY_IN = [[-5.8, -1], [5.8, -1], [3.6, 2.8], [-3.6, 2.8]];     // inside of the ticket bay (x from 73.8, y from W)
module bay_in(z0, h) translate([ft(73.8), ft(W), ft(z0)]) linear_extrude(ft(h)) polygon([for (q = BAY_IN) [ft(q[0]), ft(q[1])]]);
// hollow the building and open the windows and doors from the inside
module inside_cut() {
    top = SHOW_CEILING ? CEIL : PLATE + 0.05;
    fbox(X0 + IW, IW, FLOOR, L_MAIN - 2 * IW, W - 2 * IW, top - FLOOR);
    bay_in(FLOOR, top - FLOOR);
    for (o = WINS)  on_face(BLK0, o[0], o[1]) translate([-ft(o[2]) / 2, ft(o[4]), -ft(1.2)]) cube([ft(o[2]), ft(o[3]), ft(1.19)]);
    for (o = DOORS) on_face(BLK0, o[0], o[1]) translate([-ft(o[2]) / 2, ft(FLOOR), -ft(1.2)]) cube([ft(o[2]), ft(o[3]), ft(1.19)]);
}
// double bench along y (back between the two seats), wall bench along x against a wall
module bench2(x, y0, y1) {
    fbox(x - 1.9, y0, FLOOR, 3.8, y1 - y0, 0.6);  fbox(x - 1.8, y0, FLOOR + 1.4, 3.6, y1 - y0, 0.25);
    fbox(x - 0.12, y0, FLOOR + 1.6, 0.24, y1 - y0, 1.8);
    for (yy = [y0, y1 - 0.25]) fbox(x - 1.9, yy, FLOOR, 3.8, 0.25, 2.3);
}
module bench_wall(x0, x1, track) let (y = track ? W - IW - 1.8 : IW) {
    fbox(x0, y, FLOOR, x1 - x0, 1.8, 0.6);  fbox(x0, y, FLOOR + 1.4, x1 - x0, 1.8, 0.25);
    fbox(x0, track ? W - IW - 0.25 : IW, FLOOR + 1.6, x1 - x0, 0.25, 1.8);
}
module lamp(x, y) {
    paint("iron") translate([ft(x), ft(y), ft(CEIL - 2.2)]) cylinder(d = ft(0.12), h = ft(2.2), $fn = 8);
    paint("lamp") translate([ft(x), ft(y), ft(CEIL - 2.6)]) sphere(d = ft(1.1), $fn = 20);
}
module interior() {
    // floors (main room line and the bay) and ceiling
    paint("floor") { fbox(X0 + IW, IW, FLOOR - 0.06, L_MAIN - 2 * IW, W - 2 * IW, 0.06); bay_in(FLOOR - 0.06, 0.06); }
    if (SHOW_CEILING) paint("plaster") fbox(X0 + IW, IW, CEIL - 0.1, L_MAIN - 2 * IW, W - 2 * IW, 0.1);
    paint("plaster") {
        wall_x(64.4, 0, W, [[8.2, 11.2]]);                  // waiting room | passage and ticket office
        wall_x(82.4, 0, W, [[8.2, 11.2]]);                  // passage and ticket office | smoking room
        wall_y(7.5, 64.4, 82.4, [[66.8, 69.6], [77.2, 80.0]]);   // toilets | passage (women, men doors)
        wall_x(73.4, 0, 7.5);                               // women | men
        difference() {                                      // passage | ticket office, with the ticket window
            wall_y(12.9, 64.4, 82.4, [[79.4, 82.0]]);       // ticket-office door ESTIMATE
            fbox(71.0, 11.9, FLOOR + 3.6, 5.0, 2, 3.2);
        }
        wall_x(102.9, 0, W, [[22.4, 26.0]]);                // smoking room | baggage room (plan door by the track wall)
        wall_y(6.7, 102.9, 111.5, [[106.0, 108.6]]);        // coal bin
        wall_x(111.5, 0, 6.7);
    }
    // chimney breasts down to the floor (the hollowing took the inside of the chimneys away)
    paint("brick") for (c = [65.3, 103.3]) fbox(c - 0.8, 13.75 - 0.8, FLOOR, 1.6, 1.6, CEIL - FLOOR);
    paint("wood") {
        for (x = [33.5, 41.0, 48.7, 56.4]) bench2(x, 6.7, 22.2);           // general waiting room, four double benches
        bench_wall(29.0, 36.0, false); bench_wall(40.3, 60.3, false);       // along the town wall
        bench_wall(29.0, 36.4, true);  bench_wall(40.6, 49.2, true);        // along the track wall
        for (x = [89.3, 97.8]) bench2(x, 5.8, 22.6);                        // smoking room
        bench_wall(86.7, 97.8, false);
        fbox(70.8, 12.2, FLOOR + 3.5, 5.4, 1.4, 0.15);                      // ticket-window shelf
        for (x = [71.6 : 0.8 : 75.6]) fbox(x, 12.85, FLOOR + 3.65, 0.08, 0.1, 3.1);   // ticket-window grille
        fbox(69.5, W - 1.2, FLOOR, 8.6, 2.6, 2.6);                         // operator's desk in the bay, ESTIMATE
        fbox(65.4, 15.0, FLOOR, 2.0, 7.0, 3.3);                            // ticket case, ESTIMATE
    }
    paint("iron") {
        fbox(80.0, 14.0, FLOOR, 2.0, 2.0, 3.2);                            // safe, ESTIMATE
        translate([ft(107.6), ft(13.2), ft(FLOOR)]) cylinder(d = ft(2.2), h = ft(3.4), $fn = 24);   // baggage-room stove (plan)
        hull() { translate([ft(107.6), ft(13.2), ft(FLOOR + 3.4)]) cylinder(d = ft(0.5), h = ft(4), $fn = 12);
                 translate([ft(103.3), ft(13.75), ft(FLOOR + 7)]) cylinder(d = ft(0.5), h = ft(0.4), $fn = 12); }
        fbox(107.6, 16.4, FLOOR, 11.6, 9.7, 0.12);                         // platform scale (plan)
        fbox(106.4, 20.0, FLOOR, 0.9, 1.6, 4.6);                           // scale beam and stand
    }
    paint("porcelain") for (x = [68.9, 77.9]) {                            // one toilet and basin each, ESTIMATE
        fbox(x - 0.8, IW, FLOOR, 1.6, 2.2, 1.4);
        fbox(x + 2.0, IW, FLOOR + 2.4, 1.6, 1.3, 0.6);
    }
    for (p = [[37, 9], [37, 18.5], [52, 9], [52, 18.5], [73.4, 10.2], [73.4, 20.5], [92.6, 9], [92.6, 18.5], [116, 13.75]])
        lamp(p[0], p[1]);
}

// what is kept when SHOW_ROOF is false: everything below 9 ft, the building up to its plate, the pavilion
module keep_no_roof() {
    fbox(-10, -10, -1, L_ALL + 20, W + 30, 10);
    fbox(X0 - 0.6, -0.6, -1, L_MAIN + 1.2, W + 1.2, PLATE + 1.01);
    fbox(66.3, W, -1, 15, 3.7, PLATE + 1.01);
    fbox(-10, -10, -1, X0 - 0.6 + 10, W + 30, 30);
}
module stoughton_s() {
    if (!SHOW_INTERIOR && SHOW_ROOF) shell_s();
    else {
        difference() {
            if (SHOW_ROOF) shell_s(); else intersection() { shell_s(); keep_no_roof(); }
            if (SHOW_INTERIOR) inside_cut();
        }
        if (SHOW_INTERIOR) interior();
    }
}
module place() translate([ft(L_ALL), 0, 0]) mirror([1, 0, 0]) children();   // to the real (sheet) hand

// ---- print parts (Rev 2, 10 Dec 2026) -------------------------------------------------
// Regions in south coordinates (feet).  Building / pavilion split at XS, just south of the
// building's south wall.  Walls go to the plate; the roof lifts off with the gables.
XS = X0 - 0.6;
BED = PRINTER == "GIGA" ? [780, 780, 980] : [240, 240, 240];
PIERS = [for (xc = [0.8, 26.62], yc = [0.8, 26.7]) [xc, yc]];
// walls print as an open ring (no top, no bottom): no supports, the roof sits on the plate
WALL_MM = 2.4;                      // printed wall thickness at every scale
WT = WALL_MM / ft(1);               // the same in feet
module r_walls()   difference() {
                     union() { fbox(XS, -0.6, -0.2, L_ALL + 1 - XS, W + 1.2, PLATE + 0.2);  // walls, trim, bands
                               fbox(66.3, W, -0.2, 15, 3.7, PLATE + 0.2); }                 // ticket bay
                     fbox(X0 + WT, WT, -1, L_MAIN - 2 * WT, W - 2 * WT, PLATE + 2); }       // hollow inside
module r_plat()    difference() { fbox(-6, W + 0.6, -0.3, L_ALL + 16, 15, 1.13); r_walls(); }
module r_roof()    difference() { fbox(XS, -6, -0.3, L_ALL + 6 - XS, W + 13, 33); r_walls(); r_plat();
                                  fbox(X0 + WT, WT, -1, L_MAIN - 2 * WT, W - 2 * WT, PLATE + 1); }   // nothing below the plate inside
module r_pcols()   for (c = PIERS) fbox(c[0] - 1.45, c[1] - 1.45, -0.3, 2.9, 2.9, 12.3);    // piers with caps
module r_ppiers()  difference() { union() { fbox(-6, -6, -0.3, XS + 6, W + 13, 10.3); r_pcols(); } r_plat(); }
module r_proof()   difference() { fbox(-6, -6, 10, XS + 6, W + 13, 23); r_pcols(); r_plat(); }

// name, region, bounding box in feet [x0, y0, z0], [x1, y1, z1]
PIECES = [
    ["building_walls", [XS, -0.6, 0],    [L_ALL + 0.4, W + 3.7, PLATE]],
    ["building_roof",  [XS, -4, 9],      [L_ALL + 2, W + 6, 29]],
    ["pavilion_piers", [-0.6, -0.6, 0],  [28.2, 28.2, 12.0]],
    ["pavilion_roof",  [-3.5, -3.5, 10], [XS, W + 3.5, 15.5]],
    ["platform",       [-5, W + 0.6, 0], [L_ALL + 10, W + 14, 0.8]]
];
module region(n) {
    if (n == "building_walls") r_walls(); else if (n == "building_roof") r_roof();
    else if (n == "pavilion_piers") r_ppiers(); else if (n == "pavilion_roof") r_proof();
    else if (n == "platform") r_plat();
}
function piece(n) = [for (p = PIECES) if (p[0] == n) p][0];
function ncut(p) = [for (d = [0 : 2]) max(1, ceil(ft(p[2][d] - p[1][d]) / BED[d]))];
function sections(p) = ncut(p)[0] * ncut(p)[1] * ncut(p)[2];
// one section, mirrored to the real hand and moved to the origin, flat on the bed
module print_piece(n, k) {
    p = piece(n);  c = ncut(p);
    i = k % c[0];  j = floor(k / c[0]) % c[1];  l = floor(k / (c[0] * c[1]));
    L = [for (d = [0 : 2]) (p[2][d] - p[1][d]) / c[d]];
    lo = [p[1][0] + i * L[0], p[1][1] + j * L[1], p[1][2] + l * L[2]];
    translate([-ft(L_ALL - lo[0] - L[0]), -ft(lo[1]), -ft(lo[2])]) place()
        intersection() { stoughton_s(); region(n); fbox(lo[0], lo[1], lo[2], L[0], L[1], L[2]); }
}

if (LIST) for (p = PIECES) echo(str("PART|", p[0], "|", sections(p)));
else if (SHOW == "all") place() stoughton_s();
else if (len([for (p = PIECES) if (p[0] == SHOW) 1]) > 0) print_piece(SHOW, TILE);
