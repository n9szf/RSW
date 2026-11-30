// =====================================================================
//  MILWAUKEE ROAD - MINNEAPOLIS, MINN. PASSENGER STATION (1899)
//  Charles S. Frost, architect.  Head house with the 1899 tower (Giralda-style
//  spire, lost 1941), midway, 625 ft train shed, baggage building.
//  HAND-BUILT - not written by the depot generator; do not overwrite.
//  Rib Side Works, 26 Nov 2026 (rev 1, first shape); 28 Nov 2026 rev 2 - sizes read from the
//  half-size MPL sheets (about 5000 px, 1/4 in = 1 ft sheets at 22.7 px/ft, 1/8 in sheets at 11.35 px/ft).
//
//  SOURCES
//   - MPL drawings 1899, MilwRoad 8483-8502 (private, in copyright):
//     Research Library / RSW / Stations / Minnesota / Minneapolis.  Rev 1 read
//     from the SMALL copies (about 1250 px); proportions only, no dimension text.
//   - NRHP nomination 1978 (reference / Station photos web / Minneapolis / 16):
//     shed 625 x 100 ft, 40 ft at the monitor ridge, five stub tracks, one
//     100 ft riveted Fink truss, steel posts with pierced brackets under a
//     longitudinal lattice beam; baggage room 225 x 20 x 14 ft with a 75 ft
//     brick chimney; head house three stories (50 ft) on the street fronts,
//     pink granite first story, yellow brick above, Roman arches through
//     stories 2-3, heavy cornice; tower 140 ft, cornice at about 100 ft today.
//   - Sheet 01 (front elevation, scaled so the finial = 140 ft, 7.64 px/ft):
//     main parapet 46 ft, tower shaft cornice 86-91 ft, open clock stage
//     94-106 ft, corner urns, bell-shaped scaled spire 112-126 ft, lantern,
//     finial 140 ft.  Front (Third Ave) about 92 ft; tower 18 ft square.
//   - Sheet 03 (south elevation, Washington Ave): about 95 ft; two plain bays
//     at each end, five arched bays in the middle, arched entrance; one-story
//     midway with two large arches at the track end.
//   - Colours from web photos 06, 08, 12 (2009-2018, daylight): buff-orange
//     brick (the NRHP "yellow brick"), pinkish-gray granite.
//  REV 2 FROM THE HALF-SIZE SHEETS (28 Nov 2026):
//   sheet 07 plan: head house 121 ft (E-W, north wall string 34-4, 9-1, 4 x 16-6, 11-8) by
//     120 ft (Third Ave front: 25-4 1/2 + 22-5 1/2 each side of the tower); midway 29-8 deep, full
//     width, 30 ft skylight; baggage building 26 ft deep on the north side, flush with the head house
//     north wall; shed between it and the south wall line; track centres 40-6, 66, 79, 104-6 ft from
//     the north wall (FOUR tracks in 1899 - NRHP's five came later).
//   sheet 01 front elevation and tower half-section: tower 23 ft square (11-9 centre line to face),
//     clock centre 105 ft (11 ft dia), shaft cornice 121 ft, clock stage 125-140, cornice 143, urns
//     to 152, scaled spire to 165, lantern 165-172, finial 188 ft.  Granite story 1-5 courses, 23 ft.
//     NOTE: NRHP says 140 ft; the drawing and the 1908 photo (01) both give about 175-188 ft.
//   sheet 03 south elevation: 120 ft; plain bays at 12, 22, 98, 108 ft; five Roman arches at 36, 48,
//     60, 72, 85 ft (10.8 ft wide, crown 49 ft); roundels; arched entrance with canopy at 76 ft;
//     cornice 55, parapet 62; midway 31 ft with two 12-8 arches (crown 18 ft), top 25 ft.
//   sheet 11 cross section: stories about 17.5 / 17 / 15.5 ft; raised skylight over the waiting room.
//   sheet 15 train shed: "600 ft long, 24 bays, trusses and cols 25 ft o.c.", posts about 94 ft
//     apart, Fink truss, two-step monitor (glazed clerestory + louvred lantern), glazed gable ends.
//     The drawing's heights (eave 23, lantern 63 ft) were NOT built: the 1908 photo shows the shed
//     top just under the head house cornice (NRHP: 40 ft at the ridge).  Rev 2 keeps the drawn
//     profile and scales it to a 40 ft ridge - ESTIMATE, see TDQ.
//   sheet 19 baggage building: about 237 ft long; first 58 ft (midway end) two stories, 27 ft;
//     rest one story, 15 ft; boiler room and 75 ft stack at the east end.
//  ESTIMATE still:
//   north and east fronts (north copied from the south; east = three arched doors to the
//   midway); window sash details; shed heights (scaled to 40 ft); platform widths; baggage
//   building openings; stack size; spire colour (dark slate) and its octagonal plan; door colour.
//
//  x = along the tracks (x = 0 is the Third Ave front, tracks run to +x),
//  y = 0 is the Washington Ave (south) face, +y north.  z = 0 grade.  Feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  Whole complex is about 760 ft long
//  (G about 26 ft / 8 m, O about 16 ft, HO about 8.7 ft).  Not cut for printing yet.
// =====================================================================
SCALE = 29;
SHOW_SHED     = true;    // 625 ft train shed
SHOW_BAGGAGE  = true;    // baggage building and 75 ft chimney
SHOW_TRACKS   = true;    // rails on the five stub tracks
SHOW_UMBRELLA = false;   // umbrella shed beyond the train shed (NRHP 1978; date not known - ESTIMATE)
COL_STEEL = "#3C3E40";   // train shed steel
COL_RAIL  = "#5A524C";
COL_CLOCK = "#E9E4D6";
include <../../../_common/rsw_depot.scad>

// ---- colours (photos 06, 08, 12) ----
COL_BRICK = "#C08A66";   // buff-orange "yellow" brick
COL_STONE = "#9C8A82";   // pink-gray granite
COL_TRIM  = "#B49A80";   // cornices, belts, arch rings (terra cotta / stone - ESTIMATE)
COL_ROOF  = "#4B4F55";   // slate (spire and shed) - ESTIMATE
COL_DOOR  = "#4E3322";   // dark varnished wood - ESTIMATE
COL_SASH  = "#6B4A33";   // window frames - ESTIMATE
PAINTS = [["walls", COL_BODY], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND],
          ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH], ["steel", COL_STEEL],
          ["rails", COL_RAIL], ["clock", COL_CLOCK]];

$fn = 24;
// ---- main sizes (ft) ----
HX = 121;  HY = 120;       // head house: depth along the tracks (sheet 07), Third Ave front (sheet 07)
GR = 23;                   // granite story to the top of the granite belt (sheets 01, 03)
CORN = 54;  PAR = 60;      // cornice top, parapet top (sheets 03, 11: 52-55 / 57-62)
TW = 23;  TY0 = HY / 2 - TW / 2;  TX0 = -8;   // tower 23 ft square (sheet 01), projects 8 ft (sheet 07)
MX0 = HX;  MX1 = HX + 29.7;  MH = 25;         // midway (sheets 07, 03)
SX0 = MX1;  SL = 600;  SY0 = 0;  SW = 94;     // train shed: 24 bays of 25 ft (sheet 15); posts y 0 and 94
S_EAVE = 20;  S_TOP = 32;  S_MON = 24;  S_CLR = 36;  S_LAN = 10;  S_RIDGE = 40;  S_BAY = 25;   // ESTIMATE heights, drawn profile
BX0 = SX0;  BL = 237;  BW = 26;  BH = 15;  BY0 = HY - BW;  B2L = 58;  B2H = 27;   // baggage building (sheets 07, 19)
TRACKS_Y = [HY - 104.5, HY - 79, HY - 66, HY - 40.5];   // four stub tracks in 1899 (sheet 07)

// ---------------------------------------------------------------------
//  face placement: children are built with X = along the face (ft via ft()),
//  Y = into the wall (+), Z = up.  Faces: "W" Third Ave, "S" Washington Ave,
//  "N" north, "E" track end.  (W/E use a mirror; fine for cuts and add-ons.)
// ---------------------------------------------------------------------
module onface(side, x0 = 0, x1 = HX, y0 = 0, y1 = HY) {
    if (side == "S") translate([ft(x0), ft(y0), 0]) children();
    else if (side == "N") translate([ft(x0), ft(y1), 0]) mirror([0, 1, 0]) children();
    else if (side == "W") translate([ft(x0), ft(y0), 0]) multmatrix([[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 1, 0]]) children();
    else if (side == "E") translate([ft(x1), ft(y0), 0]) multmatrix([[0, -1, 0, 0], [1, 0, 0, 0], [0, 0, 1, 0]]) children();
}
module lbox(u, w, z, h, d0, d) translate([ft(u - w / 2), ft(d0), ft(z)]) cube([ft(w), ft(d), ft(h)]);
// opening: rectangle, or arched (round top) when arch = true
module opening(u, w, z, h, d0, d, arch = false) {
    if (!arch) lbox(u, w, z, h, d0, d);
    else hull() {
        lbox(u, w, z, h - w / 2, d0, d);
        translate([ft(u), ft(d0), ft(z + h - w / 2)]) rotate([-90, 0, 0]) cylinder(r = ft(w / 2), h = ft(d), $fn = 32);
    }
}
// window set into a wall: hole cut by the caller, this adds glass and frame
module win_fill(u, w, z, h, arch = false, rec = 0.8) {
    paint("glass") opening(u, w - 0.2, z + 0.1, h - 0.2, rec, 0.1, arch);
    paint("sash") difference() {
        opening(u, w, z, h, rec - 0.15, 0.15, arch);
        opening(u, w - 0.7, z + 0.35, h - 0.7, rec - 0.3, 0.5, arch);
    }
    paint("sash") lbox(u, w, z + h * 0.55, 0.3, rec - 0.15, 0.15);        // meeting rail / transom bar
    if (w > 5) paint("sash") lbox(u, 0.3, z, arch ? h - w / 2 : h, rec - 0.15, 0.15);   // mullion
    paint("stone") lbox(u, w + 0.8, z - 0.5, 0.5, -0.3, 0.6);             // sill
}
module door_fill(u, w, z, h, arch = false, rec = 1.2) {
    paint("doors") opening(u, w - 0.1, z, arch ? h - w / 2 : h * 0.78, rec, 0.25, false);
    paint("glass") opening(u, w - 0.2, z + (arch ? h - w / 2 : h * 0.78), arch ? w / 2 - 0.1 : h * 0.22, rec + 0.05, 0.1, arch);
}

// ---------------------------------------------------------------------
//  facade data, per face: [u, w, z, h, kind]   kind 0 window, 1 arched window,
//  2 door, 3 arched door, 4 tall Roman arch recess (stories 2-3), 5 roundel
// ---------------------------------------------------------------------
function arch_bays(us, ground = true) = [for (u = us) each concat([[u, 10.8, 24, 25, 4], [u, 9.5, 25.5, 8.5, 0], [u, 8, 37, 10, 1]],
                                                                   ground ? [[u, 5.7, 5.5, 11, 0]] : [])];
function plain_bays(us) = [for (u = us) each [[u, 5.7, 26, 8.7, 0], [u, 5.7, 39, 9, 0], [u, 5.7, 5.5, 11, 0]]];
function roundels(us) = [for (u = us) [u, 2.3, 47.2, 2.3, 5]];
FRONT_W = concat(plain_bays([4.5, HY - 4.5]), arch_bays([14.6, 26.8, 38.8, HY - 38.8, HY - 26.8, HY - 14.6]),
                 roundels([20.7, 32.8, HY - 32.8, HY - 20.7]));                                  // sheet 01
SOUTH = concat(plain_bays([12.4, 21.7, 97.8, 107.6]), arch_bays([35.7, 47.8, 59.9, 84.7]), arch_bays([72.2], false),
               [[75.8, 12.7, 0.6, 21, 3]], roundels([41.8, 53.9, 66, 78.5]));                    // sheet 03
NORTH = concat(plain_bays([12.4, 21.7, 97.8, 107.6]), arch_bays([35.7, 47.8, 59.9, 72.2, 84.7]),
               roundels([41.8, 53.9, 66, 78.5]));                                                // ESTIMATE (sheet 02 not read yet)
EAST  = concat([for (u = [12, 22, 98, 108]) each [[u, 5.7, 26, 8.7, 0], [u, 5.7, 39, 9, 0]]],
               [for (u = [36, 60, 84]) each [[u, 12, 0.6, 18, 3], [u, 10.8, 24, 25, 4], [u, 9.5, 25.5, 8.5, 0], [u, 8, 37, 10, 1]]]);  // ESTIMATE

module cuts(F) for (o = F) {
    if (o[4] == 0) opening(o[0], o[1], o[2], o[3], -0.1, 0.9);
    if (o[4] == 1) opening(o[0], o[1], o[2], o[3], -0.1, 0.9, true);
    if (o[4] == 2) opening(o[0], o[1], o[2], o[3], -0.1, 1.3);
    if (o[4] == 3) opening(o[0], o[1], o[2], o[3], -0.1, 1.3, true);
    if (o[4] == 4) opening(o[0], o[1], o[2], o[3], -0.1, 0.5, true);     // shallow Roman arch recess
    if (o[4] == 5) translate([ft(o[0]), -ft(0.1), ft(o[2] + 1)]) rotate([-90, 0, 0]) cylinder(r = ft(o[1] / 2), h = ft(0.4));
}
module fills(F) for (o = F) {
    if (o[4] == 0) win_fill(o[0], o[1], o[2], o[3]);
    if (o[4] == 1) win_fill(o[0], o[1], o[2], o[3], true);
    if (o[4] == 2) door_fill(o[0], o[1], o[2], o[3]);
    if (o[4] == 3) door_fill(o[0], o[1], o[2], o[3], true);
    if (o[4] == 4) paint("trim") difference() {                         // arch ring and spandrel panel
        opening(o[0], o[1] + 1.4, o[2], o[3] + 0.7, -0.25, 0.3, true);
        opening(o[0], o[1], o[2] - 0.1, o[3] + 0.1, -0.5, 1, true);
    }
    if (o[4] == 4) paint("brick") lbox(o[0], o[1], 34.5, 2, 0.4, 0.1);   // spandrel between stories 2 and 3
    if (o[4] == 5) paint("trim") translate([ft(o[0]), ft(0.25), ft(o[2] + 1)]) rotate([-90, 0, 0]) cylinder(r = ft(o[1] / 2 - 0.2), h = ft(0.1));
}
// the granite / brick split of a face's cuts
module face_cuts(side, F) onface(side) cuts(F);
module face_fills(side, F) onface(side) fills(F);

// ---------------------------------------------------------------------
//  head house
// ---------------------------------------------------------------------
module head_shell(z0, z1) difference() {
    fbox(0, 0, z0, HX, HY, z1 - z0);
    face_cuts("W", FRONT_W); face_cuts("S", SOUTH); face_cuts("N", NORTH); face_cuts("E", EAST);
    fbox(1, 1, z0 - 1, HX - 2, HY - 2, z1 - z0 + 2);                     // hollow (keeps windows dark)
}
module head_house() {
    paint("stone") difference() { head_shell(0, GR); onface("W") lbox(HY / 2, TW, -1, GR + 2, -1, 3); }
    paint("brick") head_shell(GR, CORN);
    paint("roof") fbox(1, 1, CORN - 1.4, HX - 2, HY - 2, 0.6);           // flat roof deck (top CORN - 0.8)
    // belts, cornice, parapet
    paint("stone") difference() { fbox(-0.4, -0.4, GR - 0.8, HX + 0.8, HY + 0.8, 0.8); fbox(0.5, 0.5, GR - 2, HX - 1, HY - 1, 3); }
    paint("trim") difference() { fbox(-0.25, -0.25, GR + 1, HX + 0.5, HY + 0.5, 0.5); fbox(0.5, 0.5, GR, HX - 1, HY - 1, 3); }
    paint("trim") difference() {
        union() { fbox(-1.6, -1.6, CORN - 1.2, HX + 3.2, HY + 3.2, 1.2); fbox(-0.8, -0.8, CORN - 2.4, HX + 1.6, HY + 1.6, 1.2);
                  fbox(-0.35, -0.35, CORN - 5, HX + 0.7, HY + 0.7, 2.6); }      // frieze with wreaths (flat band)
        fbox(0.5, 0.5, CORN - 6, HX - 1, HY - 1, 8);
    }
    paint("brick") difference() { fbox(0, 0, CORN, HX, HY, PAR - CORN - 0.5); fbox(1, 1, CORN - 1, HX - 2, HY - 2, 6);
        for (s = ["W", "S", "N", "E"]) onface(s) for (u = [6 : 8 : (s == "W" || s == "E" ? HY : HX) - 5]) lbox(u, 6, CORN + 0.9, 2.2, -0.1, 0.25); }
    paint("trim") difference() { fbox(-0.3, -0.3, PAR - 0.5, HX + 0.6, HY + 0.6, 0.5); fbox(0.7, 0.7, PAR - 2, HX - 1.4, HY - 1.4, 3); }
    face_fills("W", FRONT_W); face_fills("S", SOUTH); face_fills("N", NORTH); face_fills("E", EAST);
    // corner quoins (brick piers slightly proud)
    paint("brick") for (x = [-0.3, HX - 2.7]) for (y = [-0.3, HY - 2.7]) fbox(x, y, GR, 3, 3, CORN - GR - 1.2);
    // chimneys on the roof (ESTIMATE)
    paint("chimney") { fbox(26, 8, CORN, 4, 3, 12); fbox(26, HY - 11, CORN, 4, 3, 12); fbox(96, 8, CORN, 4, 3, 12); fbox(96, HY - 11, CORN, 4, 3, 12); }
    // raised skylight over the general waiting room (sheet 11)
    paint("brick") difference() { fbox(42, 34, CORN - 0.8, 46, 52, 3.8); fbox(43, 35, CORN - 1, 44, 50, 6); }
    paint("glass") hull() { fbox(43, 35, CORN + 3, 44, 50, 0.3); fbox(43, 59.5, CORN + 7, 44, 1, 0.3); }
}

// ---------------------------------------------------------------------
//  tower (1899): brick shaft, cornice, open clock stage, urns, bell spire
// ---------------------------------------------------------------------
module tbox(x, y, z, l, w, h) fbox(TX0 + x, TY0 + y, z, l, w, h);
module clock_face(d) paint("clock") rotate([-90, 0, 0]) cylinder(r = ft(d / 2), h = ft(0.2), $fn = 48);
module on_tower(side) {   // face of the tower shaft: X along face (0..TW), Y into wall
    if (side == 0) translate([ft(TX0), ft(TY0), 0]) multmatrix([[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 1, 0]]) children();
    if (side == 1) translate([ft(TX0), ft(TY0), 0]) children();
    if (side == 2) translate([ft(TX0), ft(TY0 + TW), 0]) mirror([0, 1, 0]) children();
    if (side == 3) translate([ft(TX0 + TW), ft(TY0), 0]) multmatrix([[0, -1, 0, 0], [1, 0, 0, 0], [0, 0, 1, 0]]) children();
}
module tower() {
    c = TW / 2;
    // granite base with the Third Ave entrance and its iron canopy (sheets 01, 07)
    paint("stone") difference() { tbox(0, 0, 0, TW, TW, GR); on_tower(0) opening(c, 9, 0.6, 18, -0.1, 1.4, true); }
    on_tower(0) door_fill(c, 9, 0.6, 18, true, 1.3);
    paint("doors") on_tower(0) translate([0, -ft(4), 0]) hull() {
        lbox(c, 16, 18.5, 0.4, 0, 4); lbox(c, 16, 20.3, 0.2, 4, 0.1); }
    // brick shaft to 116 ft
    paint("brick") difference() {
        tbox(0, 0, GR, TW, TW, 116 - GR);
        for (s = [0 : 3]) on_tower(s) {
            lbox(c, 15, 60, 38, -0.1, 0.6);                                   // tall recessed panel
            for (u = [c - 2.8, c + 2.8]) { opening(u, 4, 26, 8.7, -0.1, 1); opening(u, 4, 37, 9.5, -0.1, 1, true); }
            translate([ft(c), -ft(0.1), ft(53)]) rotate([-90, 0, 0]) cylinder(r = ft(2.2), h = ft(1));
        }
        tbox(1.2, 1.2, GR - 1, TW - 2.4, TW - 2.4, 120);
    }
    for (s = [0 : 3]) on_tower(s) {
        for (u = [c - 2.8, c + 2.8]) { win_fill(u, 4, 26, 8.7); win_fill(u, 4, 37, 9.5, true); }
        translate([ft(c), ft(0.5), ft(53)]) paint("glass") rotate([-90, 0, 0]) cylinder(r = ft(2.1), h = ft(0.1));
        paint("trim") translate([ft(c), -ft(0.4), ft(53)]) rotate([-90, 0, 0]) difference() {
            cylinder(r = ft(3.1), h = ft(0.4), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(2.3), h = ft(2), $fn = 40); }
        paint("trim") translate([ft(c), -ft(0.4), ft(105)]) rotate([-90, 0, 0]) difference() {   // clock surround
            cylinder(r = ft(6.4), h = ft(0.4), $fn = 48); translate([0, 0, -1]) cylinder(r = ft(5.6), h = ft(2), $fn = 48); }
        translate([ft(c), -ft(0.2), ft(105)]) clock_face(11);
        paint("doors") translate([ft(c), -ft(0.3), ft(105)]) for (a = [30, 300]) rotate([0, a, 0]) translate([-ft(0.2), 0, 0]) cube([ft(0.4), ft(0.1), ft(4.2)]);
        // corbelled arcade under the cornice
        paint("trim") for (u = [1.6 : 1.9 : TW - 1]) translate([ft(u), -ft(0.4), ft(114.2)]) rotate([-90, 0, 0]) difference() {
            cylinder(r = ft(0.9), h = ft(0.4), $fn = 16); translate([-ft(1.2), 0, -1]) cube([ft(2.4), ft(1.2), ft(1) + 2]); }
    }
    paint("trim") { tbox(-0.4, -0.4, 113.4, TW + 0.8, TW + 0.8, 0.6); tbox(-1.4, -1.4, 116, TW + 2.8, TW + 2.8, 3.5);
                    tbox(-2.1, -2.1, 119.5, TW + 4.2, TW + 4.2, 1.5); }
    // balustrade
    paint("trim") difference() { tbox(-1.2, -1.2, 121, TW + 2.4, TW + 2.4, 3.5); tbox(0, 0, 120, TW, TW, 6);
        for (s = [0 : 3]) on_tower(s) for (u = [2 : 2.2 : TW - 1.5]) lbox(u, 1.2, 121.6, 2.2, -1.5, 3); }
    paint("trim") tbox(-1.4, -1.4, 124.5, TW + 2.8, TW + 2.8, 0.7);
    // open clock stage 125-140: corner piers, arches with columns, roundels, dark core
    paint("brick") difference() {
        tbox(0.7, 0.7, 125, TW - 1.4, TW - 1.4, 15);
        for (s = [0 : 3]) on_tower(s) { opening(c, 7.5, 126.5, 12, -1, 3.5, true);
            for (u = [c - 6.8, c + 6.8]) translate([ft(u), -ft(1), ft(134)]) rotate([-90, 0, 0]) cylinder(r = ft(1.6), h = ft(3.5)); }
        tbox(3.2, 3.2, 124, TW - 6.4, TW - 6.4, 18);
    }
    paint("glass") tbox(3.7, 3.7, 125, TW - 7.4, TW - 7.4, 15);
    for (s = [0 : 3]) on_tower(s) {
        paint("trim") for (u = [c - 4.3, c + 4.3]) lbox(u, 1, 126.5, 8, 0.4, 1);      // columns
        for (u = [c - 6.8, c + 6.8]) translate([ft(u), ft(0.8), ft(134)]) clock_face(3);
    }
    paint("trim") { tbox(-0.4, -0.4, 139.5, TW + 0.8, TW + 0.8, 1); tbox(-1.3, -1.3, 140.5, TW + 2.6, TW + 2.6, 2.3); }
    // corner urns to 152 ft
    paint("trim") for (x = [0.4, TW - 2.2]) for (y = [0.4, TW - 2.2]) {
        tbox(x, y, 142.8, 1.8, 1.8, 2.2);
        translate([ft(TX0 + x + 0.9), ft(TY0 + y + 0.9), ft(146.6)]) { scale([1, 1, 1.4]) sphere(r = ft(1.3)); cylinder(r1 = ft(0.4), r2 = 0, h = ft(5.4)); }
    }
    // spire: octagonal drum, bell-shaped (ogee) scaled roof to 165, lantern to 172, dome, finial to 188
    translate([ft(TX0 + c), ft(TY0 + c), 0]) {
        paint("brick") translate([0, 0, ft(142.8)]) difference() { rotate(22.5) cylinder(r = ft(8.4), h = ft(4.5), $fn = 8);
            for (a = [0 : 90 : 270]) rotate(a) translate([ft(5), -ft(0.9), ft(0.8)]) cube([ft(5), ft(1.8), ft(3)]); }
        paint("trim") translate([0, 0, ft(147)]) rotate(22.5) cylinder(r = ft(9.1), h = ft(0.7), $fn = 8);
        paint("roof") rotate(22.5) rotate_extrude($fn = 8) polygon([for (p = [[0, 147.7], [8.7, 147.7], [8.8, 149.2], [8.3, 151.6], [6.9, 154.6],
                [5.1, 157.4], [3.8, 160.2], [3.2, 162.7], [3.0, 165], [0, 165]]) [ft(p[0]), ft(p[1])]]);
        paint("trim") translate([0, 0, ft(165)]) rotate(22.5) cylinder(r = ft(3.5), h = ft(0.6), $fn = 8);
        paint("trim") translate([0, 0, ft(165.6)]) difference() { rotate(22.5) cylinder(r = ft(2.9), h = ft(5.8), $fn = 8);
            for (a = [0 : 45 : 315]) rotate(a) translate([ft(1.5), -ft(0.55), ft(0.7)]) cube([ft(2.5), ft(1.1), ft(4)]); }
        paint("glass") translate([0, 0, ft(165.7)]) cylinder(r = ft(1.8), h = ft(5.6), $fn = 8);
        paint("roof") translate([0, 0, ft(171.4)]) { rotate(22.5) cylinder(r1 = ft(3.3), r2 = ft(1.5), h = ft(1.5), $fn = 8);
            translate([0, 0, ft(1.5)]) scale([1, 1, 1.2]) sphere(r = ft(1.45)); }
        paint("trim") translate([0, 0, ft(174.5)]) { cylinder(r = ft(0.22), h = ft(13.5), $fn = 8);
            translate([0, 0, ft(3)]) sphere(r = ft(0.7)); translate([0, 0, ft(5.2)]) sphere(r = ft(0.45));
            translate([0, 0, ft(8.5)]) for (a = [0, 90]) rotate(a) translate([-ft(1.4), -ft(0.08), 0]) cube([ft(2.8), ft(0.16), ft(0.16)]); }   // star / cross arms
    }
}

// ---------------------------------------------------------------------
//  midway (one story, between head house and shed)
// ---------------------------------------------------------------------
MID_S = [[9.6, 12.7, 0.6, 17.4, 3], [22.3, 12.7, 0.6, 17.4, 3]];   // two big arches (sheet 03); north the same (ESTIMATE)
module midway() {
    paint("stone") difference() {
        fbox(MX0, 0, 0, MX1 - MX0, HY, MH);
        onface("S", MX0) cuts(MID_S);  onface("N", MX0, MX1, 0, HY) cuts(MID_S);
        fbox(MX0 + 1.5, 1.5, -1, MX1 - MX0 - 1.51, HY - 3, MH + 2);
        fbox(MX1 - 2, 1.5, -1, 3, SW - 1.5, S_EAVE - 2);                   // open to the shed (gates in life)
    }
    onface("S", MX0) fills(MID_S);  onface("N", MX0, MX1, 0, HY) fills(MID_S);
    paint("trim") difference() { fbox(MX0 - 0.01, -0.7, MH - 1.5, MX1 - MX0, HY + 1.4, 1.5); fbox(MX0, 0.6, MH - 3, MX1 - MX0 + 1, HY - 1.2, 5); }
    paint("roof") fbox(MX0, 0, MH - 1.8, MX1 - MX0, HY, 0.5);
    paint("glass") hull() { fbox(MX0 + 2, 45, MH - 1.3, MX1 - MX0 - 4, 30, 0.3); fbox(MX0 + 2, 59.5, MH + 2, MX1 - MX0 - 4, 1, 0.3); }   // 30 ft skylight (sheet 07)
    paint("platform") fbox(MX0, 0, 0, MX1 - MX0, HY, 0.8);
}

// ---------------------------------------------------------------------
//  train shed (sheet 15): posts every 25 ft both sides, lattice beams, Fink
//  trusses, slate slopes, glazed clerestory and louvred lantern, glazed gable
//  at the track end; heights scaled to the 40 ft ridge that was built (ESTIMATE)
// ---------------------------------------------------------------------
SC = SY0 + SW / 2;   // shed centre line
function roof_z(y) = let (d = abs(y - SC)) d >= S_MON / 2 ? S_EAVE + (S_TOP - S_EAVE) * (SW / 2 - d) / (SW / 2 - S_MON / 2) : S_TOP;
module member(a, b, t = 0.6, x = 0) hull() { translate([ft(x - t / 2), ft(a[0] - t / 2), ft(a[1] - t / 2)]) cube(ft(t));
                                            translate([ft(x - t / 2), ft(b[0] - t / 2), ft(b[1] - t / 2)]) cube(ft(t)); }
module fink(x) {
    y0 = SY0; y1 = SY0 + SW; m = SC; e = S_EAVE; t = S_TOP - 0.6;
    q1 = [y0 + SW / 4, (e + t) / 2]; q2 = [y1 - SW / 4, (e + t) / 2];
    b1 = [y0 + SW / 3, e + 1.5]; b2 = [y1 - SW / 3, e + 1.5];
    member([y0, e], [m - S_MON / 2, t], 0.8, x); member([y1, e], [m + S_MON / 2, t], 0.8, x);      // top chords
    member([m - S_MON / 2, t], [m + S_MON / 2, t], 0.6, x);
    member([y0, e], b1, 0.6, x); member(b1, b2, 0.6, x); member(b2, [y1, e], 0.6, x);              // bottom chord (cambered)
    for (p = [[b1, q1], [b1, [m - S_MON / 2, t]], [b2, q2], [b2, [m + S_MON / 2, t]], [b1, [m, t]], [b2, [m, t]],
              [[y0 + SW / 6, e + 0.75], q1], [[y1 - SW / 6, e + 0.75], q2]])
        member(p[0], p[1], 0.35, x);
    // monitor posts
    for (sd = [-1, 1]) { member([m + sd * S_MON / 2, t], [m + sd * S_MON / 2, S_CLR], 0.4, x);
                         member([m + sd * S_LAN / 2, S_CLR + 1], [m + sd * S_LAN / 2, S_RIDGE - 1.2], 0.3, x); }
}
module slope(ya, za, yb, zb, x0 = SX0, l = SL) hull() { fbox(x0, ya - 0.05, za, l, 0.1, 0.4); fbox(x0, yb - 0.05, zb, l, 0.1, 0.4); }
module shed() {
    n = round(SL / S_BAY);
    paint("steel") for (i = [0 : n]) let (x = SX0 + i * S_BAY) {
        for (y = [SY0, SY0 + SW]) {
            fbox(x - 0.5, y - 0.5, 0, 1, 1, S_EAVE);                               // post (latticed in life)
            fbox(x - 0.8, y - 0.8, 0, 1.6, 1.6, 1.2);
            for (sd = [-1, 1]) hull() { fbox(x - 0.1, y - 0.2 + sd * 0.4, S_EAVE - 5, 0.2, 0.4, 0.2); fbox(x - 0.1, y + sd * 3.5 - 0.2, S_EAVE - 0.4, 0.2, 0.4, 0.4); }
        }
        fink(x);
    }
    paint("stone") for (i = [0 : n]) for (y = [SY0, SY0 + SW]) fbox(SX0 + i * S_BAY - 1, y - 1, -0.3, 2, 2, 1.1);   // cap stones
    paint("steel") for (y = [SY0, SY0 + SW]) difference() {                        // longitudinal lattice beams
        fbox(SX0 - 0.5, y - 0.3, S_EAVE - 3, SL + 1, 0.6, 3);
        for (x = [SX0 + 1.5 : 3 : SX0 + SL - 1]) translate([ft(x), ft(y - 1), ft(S_EAVE - 1.5)]) rotate([0, 45, 0]) cube([ft(1.2), ft(2), ft(1.2)], center = true);
    }
    ov = 3; zo = S_EAVE - ov * (S_TOP - S_EAVE) / (SW / 2 - S_MON / 2);
    paint("roof") { slope(SY0 - ov, zo, SC - S_MON / 2, S_TOP); slope(SY0 + SW + ov, zo, SC + S_MON / 2, S_TOP);   // main slate slopes
                    slope(SC - S_MON / 2 - 1, S_CLR, SC - S_LAN / 2, S_CLR + 1.5); slope(SC + S_MON / 2 + 1, S_CLR, SC + S_LAN / 2, S_CLR + 1.5);
                    slope(SC - S_LAN / 2 - 0.8, S_RIDGE - 1, SC, S_RIDGE); slope(SC + S_LAN / 2 + 0.8, S_RIDGE - 1, SC, S_RIDGE); }
    paint("glass") for (sd = [-1, 1]) fbox(SX0 + 1, SC + sd * S_MON / 2 - 0.1, S_TOP + 0.3, SL - 1, 0.2, S_CLR - S_TOP - 0.3);   // glazed clerestory
    paint("steel") for (sd = [-1, 1]) difference() { fbox(SX0 + 1, SC + sd * S_LAN / 2 - 0.15, S_CLR + 1.3, SL - 1, 0.3, S_RIDGE - S_CLR - 2.4);   // louvred lantern
        for (x = [SX0 + 3 : 2.5 : SX0 + SL - 2]) fbox(x, SC + sd * S_LAN / 2 - 1, S_CLR + 1.7, 1.6, 2, S_RIDGE - S_CLR - 3.2); }
    // glazed gable at the track end (arched lower edge simplified - ESTIMATE)
    translate([ft(SX0 + SL - 0.2), 0, 0]) rotate([90, 0, 90]) {
        paint("glass") linear_extrude(ft(0.15)) polygon([for (p = [[SY0 + 2, S_EAVE + 1.5], [SC - S_MON / 2, S_TOP - 0.3], [SC - S_MON / 2, S_CLR - 0.2],
                [SC + S_MON / 2, S_CLR - 0.2], [SC + S_MON / 2, S_TOP - 0.3], [SY0 + SW - 2, S_EAVE + 1.5]]) [ft(p[0]), ft(p[1])]]);
        paint("steel") for (yy = [SY0 + 6 : 6 : SY0 + SW - 5]) translate([ft(yy - 0.15), ft(S_EAVE + 1.5), 0]) cube([ft(0.3), ft(roof_z(yy) - S_EAVE - 1.6), ft(0.3)]);
        paint("steel") translate([ft(SY0 + 1), ft(S_EAVE + 0.8), 0]) cube([ft(SW - 2), ft(0.8), ft(0.4)]);
    }
    // smoke jacks over the tracks (ESTIMATE)
    paint("steel") for (x = [SX0 + 40, SX0 + SL / 2]) for (y = TRACKS_Y) if (abs(y - SC) > S_MON / 2 + 3) fbox(x, y - 1.5, roof_z(y) - 1, 6, 3, 5);
    // platforms between the tracks (sheet 07 track centres; widths ESTIMATE)
    T = TRACKS_Y;
    paint("platform") for (p = [[SY0, T[0] - 5.5], [T[0] + 5.5, T[1] - 5.5], [T[2] + 5.5, T[3] - 5.5], [T[3] + 5.5, SY0 + SW]])
        fbox(SX0, p[0], 0, SL + 2, p[1] - p[0], 0.8);
    if (SHOW_TRACKS) paint("rails") for (y = TRACKS_Y) for (r = [-2.35, 2.35]) fbox(SX0 + 12, y + r - 0.12, 0, SL + 40, 0.24, 0.55);
}

// ---------------------------------------------------------------------
//  baggage building (sheet 19): 237 ft, first 58 ft two stories, rest one
//  story, boiler room and 75 ft stack at the east end
// ---------------------------------------------------------------------
module bag_part(x0, l, h, upper) {
    paint("brick") difference() {
        fbox(x0, BY0, 0, l, BW, h);
        fbox(x0 + 1, BY0 + 1, -1, l - 2, BW - 2, h + 2);
        for (x = [x0 + 9 : 16 : x0 + l - 6]) fbox(x - 3, BY0 - 0.1, 1, 6, 1.2, 9.5);                  // doors to the tracks
        for (x = [x0 + 17 : 16 : x0 + l - 6]) fbox(x - 1.75, BY0 - 0.1, 4.5, 3.5, 1.2, 6);            // windows, track side
        for (x = [x0 + 6 : 9 : x0 + l - 4]) fbox(x - 1.75, BY0 + BW - 1.1, 4.5, 3.5, 1.2, 6);         // windows, road side
        if (upper) for (side = [BY0 - 0.1, BY0 + BW - 1.1]) for (x = [x0 + 6 : 8 : x0 + l - 4]) fbox(x - 1.75, side, h - 10, 3.5, 1.2, 5.5);
    }
    paint("doors") for (x = [x0 + 9 : 16 : x0 + l - 6]) fbox(x - 3, BY0 + 0.6, 1, 6, 0.2, 9.5);
    paint("glass") { for (x = [x0 + 17 : 16 : x0 + l - 6]) fbox(x - 1.75, BY0 + 0.6, 4.5, 3.5, 0.1, 6);
                     for (x = [x0 + 6 : 9 : x0 + l - 4]) fbox(x - 1.75, BY0 + BW - 0.7, 4.5, 3.5, 0.1, 6);
                     if (upper) for (side = [BY0 + 0.6, BY0 + BW - 0.7]) for (x = [x0 + 6 : 8 : x0 + l - 4]) fbox(x - 1.75, side, h - 10, 3.5, 0.1, 5.5); }
    paint("stone") difference() { fbox(x0 - 0.2, BY0 - 0.2, 0, l + 0.4, BW + 0.4, 1.5); fbox(x0 + 0.5, BY0 + 0.5, -1, l - 1, BW - 1, 4); }
    paint("trim") difference() { fbox(x0 - 0.4, BY0 - 0.4, h - 0.9, l + 0.8, BW + 0.8, 0.9); fbox(x0 + 0.5, BY0 + 0.5, h - 2, l - 1, BW - 1, 4); }
    paint("roof") fbox(x0, BY0, h - 1.3, l, BW, 0.5);
}
module baggage() {
    bag_part(BX0, B2L, B2H, true);
    bag_part(BX0 + B2L, BL - B2L, BH, false);
    // 75 ft stack at the east end (boiler room)
    paint("chimney") translate([ft(BX0 + BL - 6), ft(BY0 + BW / 2), 0]) {
        translate([-ft(5), -ft(5), 0]) cube([ft(10), ft(10), ft(BH + 3)]);
        hull() { translate([-ft(4), -ft(4), ft(BH + 3)]) cube([ft(8), ft(8), ft(0.1)]); translate([-ft(3), -ft(3), ft(72)]) cube([ft(6), ft(6), ft(0.1)]); }
        translate([-ft(3.6), -ft(3.6), ft(72)]) cube([ft(7.2), ft(7.2), ft(3)]);
    }
}
module umbrella() {
    paint("steel") for (x = [SX0 + SL + 5 : 25 : SX0 + SL + 300]) fbox(x - 0.4, SY0 + SW / 2 - 0.4, 0, 0.8, 0.8, 14);
    paint("roof") fbox(SX0 + SL, SY0 + SW / 2 - 10, 14, 305, 20, 0.6);
}

// ---------------------------------------------------------------------
head_house();
tower();
midway();
if (SHOW_SHED) shed();
if (SHOW_BAGGAGE) baggage();
if (SHOW_UMBRELLA) umbrella();
paint("foundation") fbox(-14, -8, -0.3, MX1 + 14, HY + 16, 0.3);    // sidewalks / base pad
if (SHOW_SHED) paint("foundation") fbox(SX0, SY0 - 6, -0.3, SL + 45, HY + 14, 0.3);   // ballast / yard ground
