// =====================================================================
//  MILWAUKEE ROAD - GARCIA, WASH. DEPOT (west slope of Snoqualmie Pass, King County)
//  Small one-storey frame depot with an operator's bay, at the Garcia passing siding about
//  2 miles east of the Change Creek trestle (47.4237 N, 121.6223 W, USGS GNIS 1519890).
//  Built about 1909-1911 for the Chicago, Milwaukee & Puget Sound. In 1914 agent Jim Terry and
//  his wife Jeanette (2nd trick operator) worked here. A note on the 1915 station map says the
//  depot and outbuildings were moved to a new location (date hard to read, perhaps 1928). In the
//  early 1940s a track watchman lived in the old depot (CWU photo). Gone today. Rib Side Works, 24 Dec 2026.
//
//  NO DRAWING FOUND: PNR (314 Garcia items, all bridge drawings apart from the photos and the
//  station map), MPL MilwRoad (no station item) and Flickr were searched 23-24 Dec 2026.
//  SOURCES: PNR / Cascade Rail Foundation Ainsworth photo WWAMP1973 (1914, sign end and track-side
//  eave, water tank behind); CWU Ellensburg history 290 (early 1940s, whole track side);
//  1915 station map (PNR Plat 012315 / 012316, 1 in = 100 ft, too smudged to give sizes).
//  KNOWN (from the two photos)
//   - one storey, gable roof with the ridge along the track, deep eaves and rakes on knee braces;
//     two brick chimneys at the ridge, about 3/8 and 2/3 along from the bay end.
//   - lap siding above a belt at the window sills, narrow vertical boards below it (1940s photo);
//     flat vertical pilaster boards on the walls; a wide frieze board at the plate; shingled gables
//     above the frieze with the "GARCIA" board on the gable (1914).
//   - track side, from the bay end: window, squared operator's bay (window pair with shutters in the
//     1940s), passenger door with a transom panel and two steps, window. Far end: two tall openings.
//   - sign end: one window toward the track side. 2-light-wide sash (1914 photo).
//   - plank platform along the track; ground falls away steeply behind the depot.
//  ESTIMATE (photo-scaled from the people and the door, to check)
//   - body 40 x 24 ft, floor 1.5 ft over grade, plate 11.5 ft over the floor, 8 in 12 roof,
//     3.5 ft eaves and rakes, every opening place and size (+- 1 ft), bay 9.3 x 3 ft, chimney places,
//     the whole town side (no photo: windows set to match the rooms), the platform.
//   - colours. ERA 1 (1914) light gray body, white trim (the photo shows light walls and trim);
//     ERA 2 (early 1940s watchman's house) dark brown body and trim, light shutters, boarded windows.
//   - compass: the 1914 and 1940s views disagree on which end is east (the depot was moved), so the
//     model just names the BAY END (sign end, x = 0) and the FAR END.
//
//  x along the track, x = 0 BAY end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.   ERA 1 = 1914 (default), ERA 2 = early 1940s.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_bay", "end_far", "bay", "floor", "roof" (print 2),
//    "chimney" (print 2), "ridge_cap", "peak_blocks" (2 gable-peak fillers), "platform", "boards" (ERA 2 board-overs and shutters),
//    "interior" (floor, partitions and furniture; use it instead of "floor" when fitted).
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roof and chimneys off, 2 = also cut every wall at 7.5 ft above the floor.
//    INTERIOR LAYOUT IS AN ESTIMATE: agent's office with the bay at the bay end, waiting room in the
//    middle (door on the track side), agent's living room / kitchen at the far end (a remote siding
//    where the agent lived on site; two chimneys).
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 1;
INTERIOR = 1;
CUT     = 0;
COL_WAIN   = ERA == 2 ? "#4A3A2E" : "#B9BAB4";   // vertical-board wainscot below the belt
COL_GABLE  = ERA == 2 ? "#4E3E31" : "#AEB0AA";   // shingled gables
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
COL_LINING = "#D8CCA6";  COL_FLOOR = "#9C7A52";  COL_FURN = "#6B4A2E";  COL_IRON = "#2B2B2B";   // interior
COL_SHUT   = "#8C8678";                                                                      // ERA 2 shutters, boards
include <../../../_common/rsw_depot.scad>

COL_BODY   = ERA == 2 ? "#5A4636" : "#C4C5BF";   // lap siding
COL_TRIM   = ERA == 2 ? "#3E3128" : "#ECEAE2";   // frieze, pilasters, braces, casings
COL_SASH   = COL_TRIM;
COL_ROOF   = ERA == 2 ? "#6E6A63" : "#4B4946";
COL_DOOR   = ERA == 2 ? "#3E3128" : "#6A5A48";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["gable", COL_GABLE], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["shutters", COL_SHUT],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON]];

L = 40;  W = 24;  TW = 0.5;            // outside length, width, wall thickness (ESTIMATE)
FLOOR = 1.5;                           // floor above grade (ESTIMATE)
WAINT = FLOOR + 3.0;                   // belt at the window sills
PLATE = FLOOR + 11.5;                  // wall plate (ESTIMATE)
FRIEZE = 1.3;                          // frieze board under the plate
R = 8 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 3.5;  RAKE = 3.5;
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
BAYX = [7.7, 17.0];  BAYD = 3;         // squared operator's bay, track side
CHIMS = [[15.0, 10.6], [27.7, 10.6]];  // chimney centres (ESTIMATE, from the 1940s photo)
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)
MUN = max(0.1, 0.3 * SCALE / 304.8);         // window muntin, ft (at least 0.3 mm)

// ---- openings: [x, side, w, h, sill, pair, boarded in ERA 2]  side 0 town, 1 track, 2 bay end (x = y), 3 far end
SW = 3.0;  SH = 6.0;
WINS = [
    [4.0, 1, SW, SH, WAINT, 0, 1], [32.0, 1, SW, SH, WAINT, 0, 1],                                  // track
    [4.5, 0, SW, SH, WAINT, 0, 0], [13.0, 0, SW, SH, WAINT, 0, 0], [22.0, 0, SW, SH, WAINT, 1, 0],  // town (ESTIMATE)
    [33.5, 0, SW, SH, WAINT, 0, 0],
    [W - 6.5, 2, SW, SH, WAINT, 0, 0],                                                             // bay end
    [7.0, 3, SW, SH + 0.5, WAINT - 0.5, 0, 1], [17.0, 3, SW, SH + 0.5, WAINT - 0.5, 0, 1]];       // far end
// doors: [x, side, w, h, type]  type 0 passenger with transom
DOORS = [[24.6, 1, 3.5, 7.25, 0]];

module FT() scale(304.8 / SCALE) children();
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()

// ---- windows (2 over 2) and boards, drawn in the x-z plane, z outward (as rsw_depot) -------------
module win2(w, h, sill) {
    translate([-ft(w) / 2, ft(sill), 0]) {
        paint("glass") cube([ft(w), ft(h), ft(0.06)]);
        paint("sash") {
            translate([-ft(0.4), -ft(0.4), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.4)]);            // sill
            translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.55), ft(0.3)]);              // head
            for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h), ft(0.25)]);   // casing
            translate([0, ft(h) / 2 - ft(0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]);            // meeting rail
            translate([ft(w / 2 - MUN / 2), 0, 0]) cube([ft(MUN), ft(h), ft(0.12)]);              // one muntin
        }
    }
}
module board_over(w, h, sill) translate([-ft(w + 0.4) / 2, ft(sill - 0.2), ft(0.06)]) paint("shutters") difference() {
    cube([ft(w + 0.4), ft(h + 0.4), ft(0.25)]);
    for (u = [0.55 : 0.55 : w]) translate([ft(u) - ft(0.03), -1, ft(0.25) - ft(GROOVE)]) cube([ft(0.06), ft(h) + 3, 1]);
}
module shutter_pair(w, h, sill) for (s = [-1, 1]) translate([s * ft(w / 2 + 0.4 + w / 4) - ft(w / 4), ft(sill), 0])
    paint("shutters") difference() {
        cube([ft(w / 2), ft(h), ft(0.2)]);
        for (u = [0.5 : 0.5 : w / 2 - 0.2]) translate([ft(u) - ft(0.03), -1, ft(0.2) - ft(GROOVE)]) cube([ft(0.06), ft(h) + 2, 1]);
    }
module win_any(o) {
    if (o[5]) for (s = [-1, 1]) translate([s * ft(o[2] / 2 + 0.35), 0, 0]) win2(o[2], o[3], o[4]);
    else win2(o[2], o[3], o[4]);
    if (ERA == 2 && o[6]) board_over(o[2] * (o[5] ? 2 : 1) + (o[5] ? 0.7 : 0), o[3], o[4]);
}

// ---- wall slabs, wall frame: u along the wall, v up, outside face at w = 0, inside +w ---------
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
// grooves stop TW short of each end, under the corner pilasters: where the long-wall and end-wall grooves crossed
// at a corner they left tiny loose cubes in the kit STLs (found 24 Dec 2026)
module wall_slab(len, gable) difference() {
    linear_extrude(TW) wall_shape(len, gable);
    for (v = [WAINT + 0.33 : 0.33 : PLATE - FRIEZE]) translate([TW, v, -0.01]) cube([len - 2 * TW, 0.05, GROOVE]);   // lap siding
    for (u = [TW + 0.3 : 0.3 : len - TW - 0.1]) translate([u, 0.4, -0.01]) cube([0.04, WAINT - 0.4, GROOVE]);       // vertical boards
    if (gable) for (v = [PLATE + 0.45 : 0.45 : PLATE + R * len / 2])                                             // shingle courses
        translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);
    if (gable) for (v = [PLATE : 0.45 : PLATE + R * len / 2], u = [0 : 0.8 : len])                                // shingle joints
        translate([u + (round((v - PLATE) / 0.45) % 2 == 0 ? 0 : 0.4), v + 0.05, -0.01]) cube([0.04, 0.4, GROOVE]);
}
function rake_v(len, u) = PLATE + R * min(u, len - u);      // underside of the roof over the wall at u
// knee brace: post on the wall, strut out to the roof, top arm under the roof; vtop = underside
module knee(u, vtop, reach, slope = 0) {
    hull() { translate([u - 0.15, vtop - 3.0, -0.3]) cube([0.3, 3.0 - 0.05, 0.3]); }
    hull() { translate([u - 0.15, vtop - 2.6, -0.45]) cube([0.3, 0.3, 0.2]);
             translate([u - 0.15, vtop - slope * reach - 0.45, -reach + 0.15]) cube([0.3, 0.3, 0.2]); }
    hull() { translate([u - 0.15, vtop - 0.35, -0.3]) cube([0.3, 0.3, 0.3]);                     // top arm under the roof
             translate([u - 0.15, vtop - slope * reach - 0.35, -reach]) cube([0.3, 0.3, 0.3]); }
}
module wall_painted(len, gable, braces = [], pil = []) {
    paint("wainscot") intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, WAINT, 3]); }
    paint("walls")    intersection() { wall_slab(len, gable); translate([-1, WAINT, -1]) cube([len + 2, PLATE - WAINT, 3]); }
    if (gable) paint("gable") intersection() { wall_slab(len, true); translate([-1, PLATE, -1]) cube([len + 2, 40, 3]); }
    paint("trim") {
        translate([-0.1, WAINT - 0.3, -0.22]) cube([len + 0.2, 0.35, 0.22]);        // belt at the sills
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);                // water table
        translate([-0.1, PLATE - FRIEZE, -0.15]) cube([len + 0.2, FRIEZE, 0.15]);  // frieze (runs across the gable base)
        for (u = concat([0.25, len - 0.25], pil)) translate([u - 0.25, 0.5, -0.15]) cube([0.5, PLATE - 0.5, 0.15]);   // pilasters
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])   // rake board on the wall
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
        for (b = braces) knee(b, gable ? rake_v(len, b) - 0.05 : PLATE - 0.08, gable ? RAKE - 0.3 : OV - 0.4, gable ? 0 : R);
    }
}
// place a wall-frame child on a face (outside at the face)
module face(side) {
    if (side == 0) FT() translate([0, 0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
GBR = [1.2, 6.0, 9.8, W - 9.8, W - 6.0, W - 1.2];            // knee braces under each rake
EPIL = [[W - 8.6, W - 4.4], [5.0, 9.0, 15.0, 19.0]];         // end-wall pilasters (framing the windows)
LBR_TOWN  = [1.0, 8.5, 16.5, 27.5, 37.5, L - 1.0];          // knee braces + pilasters, town eave (clear of the windows)
LBR_TRACK = [L - 1.0, L - 7.2, L - 17.5, L - 21.5, L - 28.0, L - 35.5, 1.0];   // track (u from x = L), clear of bay, door, windows

// ---- bay: squared, one storey, under the eave ------------------------------------------------
BAYH = PLATE - R * (BAYD + 0.3) - 0.55;                     // top of the bay, clear under the eave and rafter tails
SHB  = BAYH - 1.1 - WAINT;                                  // bay window height
// with INTERIOR the bay is hollow and open to the office, with real window openings (24 Dec 2026)
module bay_void() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    if (INTERIOR) {
        translate([x0 + 0.4, W - 0.6, FLOOR]) cube([bw - 0.8, BAYD + 0.2, BAYH - 0.5 - FLOOR]);
        for (k = [-1, 1]) translate([x0 + bw / 2 + k * 1.75 - 1.4, W + BAYD - 1, WAINT + 0.02]) cube([2.8, 2, SHB - 0.04]);   // 0.02 ft clear of the sill and head (no coplanar faces)
        for (s = [0, 1]) translate([s ? x0 + bw - 1 : x0 - 1, W + BAYD / 2 + 0.2 - 0.7, WAINT + 0.02]) cube([2, 1.4, SHB - 0.04]);
    }
}
module bay_body() FT() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    difference() { union() {
    paint("wainscot") difference() {
        translate([x0, W - 0.01, 0.5]) cube([bw, BAYD, WAINT - 0.5]);
        for (u = [x0 + 0.3 : 0.3 : x0 + bw - 0.1]) translate([u, W + BAYD - GROOVE + 0.01, 0.4]) cube([0.04, 1, WAINT]);
    }
    paint("walls") difference() {
        translate([x0, W - 0.01, WAINT]) cube([bw, BAYD, BAYH - WAINT]);
        for (v = [WAINT + 0.33 : 0.33 : BAYH - 0.8]) translate([x0 - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
    }
    paint("trim") {
        translate([x0 - 0.15, W, WAINT - 0.3]) cube([bw + 0.3, BAYD + 0.22, 0.35]);
        translate([x0 - 0.15, W, 0.5]) cube([bw + 0.3, BAYD + 0.15, 0.5]);
        translate([x0 - 0.15, W, BAYH - 0.9]) cube([bw + 0.3, BAYD + 0.15, 0.93]);   // stands 0.03 ft proud of the bay top
        for (u = [x0 - 0.15, x0 + bw - 0.35]) translate([u, W + BAYD - 0.35, 0.5]) cube([0.5, 0.5, BAYH - 0.5]);
    }
    } bay_void(); }
    if (INTERIOR) {
        paint("floor") translate([x0 + 0.4, W - 0.05, FLOOR - 0.3]) cube([bw - 0.8, BAYD - 0.35, 0.32]);
        paint("lining") translate([x0 + 0.4, W - 0.05, BAYH - 0.55]) cube([bw - 0.8, BAYD - 0.35, 0.06]);   // bay ceiling
    }
    for (k = [-1, 1]) translate([x0 + bw / 2 + k * 1.75, W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        win2(2.8, SHB, WAINT);
    if (ERA == 2) translate([x0 + bw / 2, W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        shutter_pair(6.3, SHB, WAINT);
    for (s = [0, 1]) translate([s ? x0 + bw + 0.01 : x0 - 0.01, W + BAYD / 2 + 0.2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8)
        win2(1.4, SHB, WAINT);
}

// ---- roof: flat panels with shingle courses, fascia, barge boards and rafter tails ------------
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;  OVS = OV / cos(A);
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.15, -0.55]) cube([Lr, 0.15, 0.55]);                                 // fascia
        for (u = [0, Lr - 0.25]) translate([u, 0, -0.65]) cube([0.25, S, 0.65]);              // barge boards
        for (u = [RAKE + 0.1 : 2 : Lr - RAKE]) translate([u, S - OVS, -0.45]) cube([0.17, OVS - 0.1, 0.45]);  // rafter tails
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
module main_roof() { for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS); ridge_cap(); peak_blocks(); }
// ridge cap: closes the joint of the two slopes along the ridge and at the gable peaks
module ridge_cap() FT() paint("roof") translate([-RAKE, W / 2, RIDGE]) rotate([90, 0, 90]) linear_extrude(MLR)
    polygon([[-0.75, -0.75 * R], [0, 0], [0.75, -0.75 * R], [0.75, -0.75 * R + 0.2], [0, 0.2], [-0.75, -0.75 * R + 0.2]]);
// peak blocks: fill the notch between the two barge boards under the ridge at each gable (24 Dec 2026)
module peak_blocks() FT() paint("trim") for (x = [-RAKE + 0.03, L + RAKE - 0.28]) translate([x, W / 2, RIDGE]) rotate([90, 0, 90])
    linear_extrude(0.25) polygon([[-1.2, -1.2 * R - 0.05], [0, -0.05], [1.2, -1.2 * R - 0.05], [0, -1.6]]);

// ---- chimneys: brick stacks just below the ridge on the town slope ---------------------------
CHTOP = RIDGE + 2.2;
module chimney(c) FT() paint("chimney") difference() {
    union() { translate([c[0] - 0.75, c[1] - 0.75, PLATE]) cube([1.5, 1.5, CHTOP - PLATE]);
              translate([c[0] - 0.93, c[1] - 0.93, CHTOP - 0.45]) cube([1.86, 1.86, 0.45]); }
    translate([c[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)
        polygon([[-5, -5], [W / 2 + 0.01, -5], [W / 2 + 0.01, PLATE + RT + R * (W / 2) - 0.05],
                 [-5, PLATE + RT + R * (-5) - 0.05]]);
}
module chimneys() for (c = CHIMS) chimney(c);

// ---- name boards on the gables, just above the frieze ----------------------------------------
module boards() for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 3.6, PLATE + 0.25, -0.25]) cube([7.2, 1.3, 0.25]);
    paint("letters") translate([W / 2, PLATE + 0.9, -0.35])
        linear_extrude(0.12) text("GARCIA", size = 0.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center", spacing = 1.15);
}

// ---- track platform (ESTIMATE) ---------------------------------------------------------------
TPL = [-10, L + 20, 9, 0.6];                         // x0, length, width, height
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              translate([DOORS[0][0] - 2.5, W, 0]) cube([5, 1.4, (FLOOR + TPL[3]) / 2]); }   // door step
    for (x = [TPL[0] + 0.5 : 0.5 : TPL[0] + TPL[1] - 0.2]) translate([x, W - 1, TPL[3] - 0.04]) cube([0.04, TPL[2] + 2, 1]);
}

// ---- the body ----------------------------------------------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false, LBR_TOWN, LBR_TOWN);
    difference() {                                     // office open to the bay when the interior is fitted
        face(1) wall_painted(L, false, LBR_TRACK, LBR_TRACK);
        if (INTERIOR) fbox(BAYX[0] + 0.6, W - 1, FLOOR, BAYX[1] - BAYX[0] - 1.2, 2, BAYH - 0.6 - FLOOR);
    }
    face(2) wall_painted(W, true, GBR, EPIL[0]);
    face(3) wall_painted(W, true, GBR, EPIL[1]);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) win_any(o);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}
module assembled() {
    if (CUT == 2) intersection() { union() { body(); interior(); } fbox(-30, -30, -1, L + 60, W + 60, FLOOR + 7.5); }
    else { body(); interior(); }
    if (CUT == 0) { main_roof(); chimneys(); }
    platform();
}

// ---- interior (ESTIMATE layout, see the header) ----------------------------------------------
CEIL = FLOOR + 10.5;                   // ceiling
PX = [19, 30];                         // partitions: office | waiting room | agent's living room
PT = 0.4;                              // partition thickness
function opens(side) = concat(
    [for (o = WINS) if (o[1] == side) for (k = o[5] ? [-1, 1] : [0]) [o[0] + k * (o[2] / 2 + 0.35), o[2], o[3], o[4], 0]],
    [for (o = DOORS) if (o[1] == side) [o[0], o[2], o[3], FLOOR, 1]]);
function ucoord(side, x) = side == 1 ? L - x : side == 2 ? W - x : x;
module lining(side, len) face(side) {
    paint("lining") difference() {
        translate([TW, FLOOR, TW]) cube([len - 2 * TW, CEIL - FLOOR, 0.06]);
        for (o = opens(side)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW - 0.1]) cube([o[1], o[2], 0.3]);
        if (side == 1) translate([L - BAYX[1] + 0.6, FLOOR, TW - 0.1]) cube([BAYX[1] - BAYX[0] - 1.2, BAYH - 0.6 - FLOOR, 0.3]);   // office open to the bay
    }
    for (o = opens(side)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW + 0.02]) {
        if (o[4] == 0) { paint("glass") cube([o[1], o[2], 0.04]);
                         paint("sash") { translate([0, o[2] / 2 - 0.08, 0]) cube([o[1], 0.16, 0.12]);
                                         for (u = [-0.3, o[1]]) translate([u, -0.3, 0]) cube([0.3, o[2] + 0.6, 0.12]);
                                         translate([-0.3, -0.35, 0]) cube([o[1] + 0.6, 0.35, 0.3]); } }    // stool
        else paint("doors") cube([o[1], o[2], 0.12]);
    }
}
module linings() { lining(0, L); lining(1, L); lining(2, W); lining(3, W); }

module partition(x, doory, tw) {     // tw = ticket window y (0 = none)
    paint("lining") difference() {
        translate([x - PT / 2, TW, FLOOR]) cube([PT, W - 2 * TW, CEIL - FLOOR]);
        translate([x - 1, doory - 1.5, FLOOR - 0.1]) cube([2, 3, 7.1]);
        if (tw) translate([x - 1, tw - 1.2, FLOOR + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        for (s = [-1, 1]) translate([x + s * (PT / 2 + 0.05) - 0.05, doory - 1.8, FLOOR]) cube([0.1, 0.3, 7.3]);   // door casing
        translate([x - PT / 2 - 0.1, doory - 1.8, FLOOR + 7]) cube([PT + 0.2, 3.6, 0.3]);
        translate([x - PT / 2 - 0.1, TW, FLOOR]) cube([PT + 0.2, W - 2 * TW, 0.5]);                                // baseboard
        if (tw) { translate([x - 1.2, tw - 1.5, FLOOR + 3.35]) cube([2.1, 3, 0.25]);   // stops short of the O/G floor cut at x = 20                                 // ticket shelf
                  for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, tw + k - 0.04, FLOOR + 3.6]) cube([0.1, 0.08, 2.4]); }  // grille
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();   // feet (inside FT)
module wall_bench(x0, y0, len, dir) {   // dir: 0 back toward -y, 1 back toward +y, 2 back toward +x
    paint("furniture") rotate_about(x0, y0, dir == 2 ? 90 : dir == 1 ? 180 : 0) {
        translate([x0, y0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
        translate([x0, y0, FLOOR + 1.4]) cube([len, 0.15, 1.75]);
        for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, FLOOR]) cube([0.2, 1.6, 1.45]);
    }
}
module stove(x, y) paint("iron") {
    translate([x, y, FLOOR]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.9, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        cylinder(r = 0.22, h = CEIL - FLOOR, $fn = 12); }
    translate([x - 1.6, y - 1.6, FLOOR]) cube([3.2, 3.2, 0.06]);                     // stove board
}
module range(x, y) paint("iron") {     // kitchen range against the town wall, pipe to the chimney
    translate([x - 2, y, FLOOR]) { cube([4, 2.4, 2.6]); translate([0, 0, 2.5]) cube([4, 0.5, 1.7]); }
    translate([x, y + 1.2, FLOOR + 2.6]) cylinder(r = 0.22, h = CEIL - FLOOR - 2.6, $fn = 12);
}
module interior_fit() FT() {
    paint("floor") difference() {                                                    // floor, plank lines
        translate([TW + 0.01, TW + 0.01, 0.5]) cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, FLOOR - 0.5]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        translate([TW + 0.6, TW + 0.6, 0]) cube([L - 2 * TW - 1.2, W - 2 * TW - 1.2, FLOOR - 0.4]);   // hollow underneath
    }
    partition(PX[0], 6, 17.5);
    partition(PX[1], 6, 0);
    // office: telegraph table across the bay, agent's desk, chairs, safe, ticket case, office stove
    paint("furniture") {
        translate([BAYX[0] + 0.6, W - TW - 2.4, FLOOR + 2.5]) cube([BAYX[1] - BAYX[0] - 1.2, 2.4, 0.15]);
        for (u = [BAYX[0] + 0.7, BAYX[1] - 0.9]) translate([u, W - TW - 2.3, FLOOR]) cube([0.2, 2.2, 2.55]);
        translate([BAYX[0] + 3, W - TW - 4.2, FLOOR]) { cube([1.3, 1.3, 1.5]); translate([0, 1.2, 0]) cube([1.3, 0.15, 3.0]); }
        translate([3, TW + 0.1, FLOOR]) { cube([4.6, 2.6, 2.5]); translate([0, 0, 2.45]) cube([4.6, 2.6, 0.17]); }  // desk
        translate([4.6, 3.6, FLOOR]) { cube([1.4, 1.4, 1.5]); translate([0, 1.3, 0]) cube([1.4, 0.15, 3.0]); }   // chair
        translate([PX[0] - PT / 2 - 2.2, 19.0, FLOOR]) cube([2.2, 4, 3.4]);                                          // ticket case
        translate([PX[0] - PT / 2 - 1.6, 19.2, FLOOR + 3.3]) cube([1.6, 3.6, 2.7]);
        translate([TW + 0.1, 8, FLOOR]) cube([1.6, 6, 6.5]);                                                         // pigeonholes
    }
    paint("iron") translate([PX[0] - PT / 2 - 2.6, TW + 0.2, FLOOR]) cube([2.4, 2.2, 3.6]);                        // safe
    stove(CHIMS[0][0], CHIMS[0][1]);
    // waiting room: wall benches both sides, stove at the second chimney
    wall_bench(PX[0] + 1, TW + 0.05, 9, 0);
    wall_bench(PX[0] + 0.5, W - TW - 0.05, 2.8, 1);  wall_bench(PX[1] - 0.5, W - TW - 0.05, 3.2, 1);
    stove(CHIMS[1][0] - 1.5, CHIMS[1][1]);
    // agent's living room: kitchen range, table and chairs, cupboard, bed, dresser
    range(33.5, TW + 0.05);
    paint("furniture") {
        translate([33, 10.5, FLOOR]) { translate([0, 0, 2.4]) cube([4, 3, 0.15]); for (i = [0.2, 3.6], j = [0.2, 2.6]) translate([i, j, 0]) cube([0.2, 0.2, 2.45]); }
        for (c = [[31.6, 11.4], [37.4, 11.4]]) translate([c[0], c[1], FLOOR]) { cube([1.2, 1.2, 1.5]); translate([c[0] < 34 ? 0 : 1.05, 0, 0]) cube([0.15, 1.2, 3.0]); }
        translate([L - TW - 1.8, 2, FLOOR]) cube([1.8, 3.5, 6.5]);                                                   // cupboard
        translate([PX[1] + PT / 2 + 0.1, W - TW - 6.6, FLOOR]) { cube([4.6, 6.5, 1.8]); cube([0.3, 6.5, 3.8]); }  // bed
        translate([L - TW - 1.8, W - TW - 4.5, FLOOR]) cube([1.8, 3.6, 3.2]);                                        // dresser
    }
}
module interior() { if (INTERIOR) { linings(); interior_fit(); } }

// ---- kit: lay parts flat and cut them to the print bed --------------------------------------
module tiles(ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), -1]) cube([ft(ex / nx), ft(ey / ny), 2000]);
                }
    }
}
EH = PLATE + R * W / 2 + 0.2;          // end wall height with gable
OUT = 3.4;                             // how far trim and braces stand off a wall
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -OUT, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "end_bay") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-OUT, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "end_far") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.3), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.5, W, 0, BAYX[1] - BAYX[0] + 1, BAYD + 1, PLATE); }
    if (PART == "interior") tiles(L - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(0.5)]) interior_fit();
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "ridge_cap") tiles(MLR, 1.5) translate([ft(RAKE), ft(0.75), -ft(RIDGE - 0.75 * R)]) translate([0, -ft(W / 2), 0]) ridge_cap();
    if (PART == "peak_blocks") for (k = [0, 1]) translate([k * ft(3), 0, 0]) translate([ft(1.2), ft(1.6), 0])   // two, laid flat
        linear_extrude(ft(0.25)) polygon([for (q = [[-1.2, -1.2 * R - 0.05], [0, -0.05], [1.2, -1.2 * R - 0.05], [0, -1.6]]) [ft(q[0]), ft(q[1])]]);
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIMS[0][0]), -ft(CHIMS[0][1]), 0]) chimney(CHIMS[0]);
    if (PART == "platform") tiles(TPL[1], TPL[2] + 1.5) translate([-ft(TPL[0]), -ft(W), 0]) platform();
    if (PART == "boards") {   // ERA 2 board-overs (track windows, far-end windows) and the bay shutters, laid flat
        for (i = [0 : 3]) translate([i * ft(SW + 1.5), 0, 0]) board_over(SW, SH + (i > 1 ? 0.5 : 0), 0);
        translate([0, ft(SH + 2), 0]) translate([ft(6.3 / 2 + 2), 0, 0]) shutter_pair(6.3, SH, 0);
    }
}

if (PART == "all") assembled(); else kit();
echo(str("Garcia depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
