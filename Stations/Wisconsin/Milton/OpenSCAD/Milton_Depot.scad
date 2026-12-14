// =====================================================================
//  MILWAUKEE ROAD - MILTON, WIS. PASSENGER STATION (built 1914)
//  Chicago, Milwaukee & St. Paul, Milwaukee - Janesville line (now WSOR Waukesha sub, MP 61.1).
//  STILL STANDS: Milton Community House, 20 Parkview Dr. (MPL: 33 S. Janesville St.), city-owned.
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the plans - not cut into
//  print sections.  Not in the generator (do not let make_depots.py overwrite it).
//
//  SOURCES (in copyright, private reference - Research Library / RSW / Stations / Wisconsin /
//  Milton / MPL drawings 1914):
//   - Album of Depot Plans, Sheet No. 99 (MPL 6270): elevations and floor plan.
//   - Drawing B-1626 "Foundation & Floor Plan AS BUILT", Chicago, June 23 1914 (MPL 7559).
//   - Drawing B-1628 (16-1918-3) "Elevations", Chicago, July 8 1914, C. P. Rawson,
//     scale 1/4 in = 1 ft (MPL 7560).
//   Red note on B-1626: "the details of this plan were followed but the layout was REVERSED
//   to conform to location plan" - waiting room at the WEST end, freight & baggage at the EAST.
//   AS_BUILT = true mirrors the drawn layout to match (default).
//
//  KNOWN (from the sheets):
//   - 101'6" overall walls: freight & baggage room 49'6" (incl. coal room) + passenger part
//     52'0" x 26'0"; open pavilion about 24 ft beyond the waiting-room end, 4 columns
//     (centres about 17'8" across, 21-22 ft along).
//   - Rooms: smoking room 12 x 25, ticket office 14 x 14 with a 3-sided operator's bay to the
//     track (12'0" at the wall, 6'0" face, 3'0" deep), waiting room 24 x 25, passage with
//     men's and women's toilets in a 15 ft x 3 ft projection on the town side.
//   - Freight room narrower (about 20 ft) and centred; its flat tar & gravel roof runs the
//     full 26 ft width on tapered wood columns at the corners, wood pilasters on the walls.
//   - Shingle gable roof over the passenger part only; tar & gravel flat roofs, with a deep
//     frieze band and paired blocks, over the freight room and the pavilion.
//   - 4" lap siding, V'd (beaded) board below the belt, cement base; two face-brick chimneys
//     with cement caps and two 16" ventilators on the ridge.
//   - Windows: double-hung 36x36 over 36x36 (track and town side), 48x18 high windows in the
//     freight room, 28x22 in the toilets; doors 2'6" with 36x18 transoms, 3'4" x 7'6" in the
//     waiting-room end; double 4-panel freight doors.
//  MEASURED from B-1628 at 1/4 in scale (about +/- 0.3 ft):
//   - Grade to: floor 1.0, belt 3.4, main eave (shingle edge) 12.3, flat-roof top 13.2,
//     frieze bottom 9.7, ridge 22.8, chimney tops 25.7.  Main roof about 7.9 in 12, 3 ft eaves.
//   - Track-side opening positions; town side from the plan.
//  ESTIMATE: column and pilaster sizes, toilet projection roof, platform, window sizes on the
//   town side and ends where only the plan shows them, colours (RSW default light gray body,
//   dark gray trim - no colour evidence for 1914).
//  INTERIOR (10 Dec 2026) from the B-1626 room layout - switches INTERIOR and CUTAWAY; see the
//   INTERIOR section for what is drawn and what is ESTIMATE.
//
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  Data below is in DRAWN coordinates: x = 0 at the freight end.
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_INTERIOR = false;   // this station draws its own interior (builder interiors added 13 Dec 2026)
FLOOR = 1.0;     // floor above grade (cement steps; B-1628)
WAIN  = 2.4;     // belt 3.4 ft above grade
AS_BUILT = true; // true: layout reversed as built (waiting room west); false: as drawn
INTERIOR = true;  // rooms and fittings from the B-1626 plan
CUTAWAY  = false; // true: cut the roof and ceilings away over the rooms to look inside

PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH],
          // interior (plan: plaster walls and ceilings, maple floors; freight room shiplap, concrete floor)
          ["plaster", "#DCD5C0"], ["floor", "#C49A62"], ["shiplap", "#9C7446"], ["concrete", "#A9A59C"],
          ["oak", "#7E5230"], ["iron", "#2B2B2B"], ["brass", "#B8923A"], ["crate", "#B89A6A"], ["porcelain", "#EDEDE6"], ["coal", "#1E1E1E"]];

module bracket(d, h) { }   // no eave brackets on the Milton drawings

// ---- dimensions (ft) ----
LF = 49.5;   LP = 52.0;   W = 26.0;     // freight part, passenger part, width
FW = 20.0;   FY = (W - FW) / 2;          // freight room walls, set back 3 ft each side
X1 = LF + LP;                            // waiting-room end wall (101.5)
EAVE = 12.3;  OV = 3.0;  RISE = (22.8 - EAVE) / (W / 2 + OV);   // about 7.9 in 12
PL   = EAVE + OV * RISE;                 // wall plate under the main roof
FRZ0 = 9.7;   FTOP = 13.2;  FOV = 1.9;    // frieze bottom, flat-roof top, flat-roof overhang
BXC = LF + 21.75;                         // operator's bay centre (15'9" + 6'0")

PASS = [LF, LP, 0, W, PL, RISE, 1, OV, 0];
FRT  = [0,  LF, FY, FW, FTOP - 0.9, 0, 5, 0, 0];      // walls only; roof drawn below
TOIL = [LF + 12.5, 15, -3, 3, 11.0, 0, 4, 0.4, 0];    // toilet projection, town side (ESTIMATE roof)
BLKS = [PASS, FRT, TOIL];

WINS = [
    // ---- passenger track side (B-1628) ----
    [59.1, 1, 3.0, 6.2, 4.1],
    [91.5, 1, 3.0, 6.2, 4.1], [95.2, 1, 3.0, 6.2, 4.1],
    // ---- passenger town side (plan B-1626) ----
    [55.0, 0, 3.0, 6.2, 4.1], [80.9, 0, 3.0, 6.2, 4.1], [96.4, 0, 3.0, 6.2, 4.1],
    // ---- toilets, town face of the projection: 28x22 ----
    [LF + 16.0, 0, 2.3, 1.8, 7.0, 2], [LF + 24.0, 0, 2.3, 1.8, 7.0, 2],
    // ---- waiting-room end (y along the end wall) ----
    [5.5, 3, 3.0, 6.2, 4.1], [20.5, 3, 3.0, 6.2, 4.1],
    // ---- freight room: 48x18 high windows ----
    [9.9, 1, 4.0, 1.5, 7.5, 1], [38.0, 1, 4.0, 1.5, 7.5, 1],
    [22.6, 0, 4.0, 1.5, 7.5, 1], [46.5, 0, 2.0, 1.5, 7.5, 1],   // town side; coal room
    [W / 2, 2, 4.0, 1.5, 7.5, 1]                               // freight end
];
DOORS = [
    [54.9, 1, 2.6, 7.0, 0],          // smoking room, track side
    [81.6, 1, 2.6, 7.0, 0],          // waiting room, track side
    [13.0, 3, 3.3, 7.5, 0],          // waiting-room end, to the pavilion
    [24.8, 1, 5.7, 7.5, 1, 1],       // freight, track side (double 4-panel)
    [32.8, 0, 5.7, 7.5, 1, 1]        // freight, town side
];
CHIMS = [[51.2, W / 2, 25.7], [74.1, W / 2, 25.7]];

// ---- pieces the builder does not draw ----
module column(x, y, h = FRZ0) {                 // tapered wood column on a cement base
    paint("foundation") fbox(x - 0.8, y - 0.8, 0, 1.6, 1.6, 0.9);
    paint("trim") {
        fbox(x - 0.7, y - 0.7, 0.9, 1.4, 1.4, 0.3);
        translate([ft(x), ft(y), ft(1.2)]) cylinder(h = ft(h - 1.6), d1 = ft(1.3), d2 = ft(1.0), $fn = 24);
        fbox(x - 0.75, y - 0.75, h - 0.4, 1.5, 1.5, 0.4);
    }
}
module pilaster(x, y, side) paint("trim")       // flat wood pilaster on a freight wall
    fbox(x - 0.6, side ? y : y - 0.35, 0.5, 1.2, 0.35, FRZ0 - 0.5);
// flat roof with frieze band on the beam line and paired blocks
module flat_roof(x0, x1, y0, y1, ends = [1, 1]) {
    paint("walls") {                                                                         // frieze band (siding colour)
        for (y = [y0, y1 - 0.6]) fbox(x0, y, FRZ0, x1 - x0, 0.6, FTOP - 0.9 - FRZ0);          // long beams
        for (k = [0, 1]) if (ends[k]) fbox(k ? x1 - 0.6 : x0, y0, FRZ0, 0.6, y1 - y0, FTOP - 0.9 - FRZ0);
    }
    paint("trim") {
        for (y = [y0 - 0.1, y1 - 0.5]) fbox(x0, y, FRZ0, x1 - x0, 0.6, 0.3);                  // trim at the band foot
        for (k = [0, 1]) if (ends[k]) fbox(k ? x1 - 0.5 : x0 - 0.1, y0, FRZ0, 0.6, y1 - y0, 0.3);
        fbox(x0 - FOV, y0 - FOV, FTOP - 0.9, x1 - x0 + 2 * FOV, y1 - y0 + 2 * FOV, 0.6);       // soffit / fascia
        for (x = [x0 + 2.5 : 5 : x1 - 1], y = [y0 - 0.35, y1 - 0.25], k = [0, 0.7])           // paired blocks
            fbox(x + k, y, FTOP - 2.0, 0.4, 0.6, 1.1);
    }
    paint("roof") fbox(x0 - FOV + 0.1, y0 - FOV + 0.1, FTOP - 0.3, x1 - x0 + 2 * FOV - 0.2, y1 - y0 + 2 * FOV - 0.2, 0.3);
}
module op_bay() {                               // 3-sided operator's bay, under the main eave
    pts = [[-6, 0], [6, 0], [3, 3], [-3, 3]];
    paint("walls") translate([ft(BXC), ft(W), ft(0.5)]) linear_extrude(ft(EAVE - 0.6 - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    paint("foundation") translate([ft(BXC), ft(W), 0]) linear_extrude(ft(1.0)) offset(delta = ft(0.1)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    paint("trim") translate([ft(BXC), ft(W), ft(FLOOR + WAIN - 0.2)]) linear_extrude(ft(0.35)) offset(delta = ft(0.15)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    // front window 3 ft, side windows 2.4 ft
    translate([ft(BXC), ft(W + 3) + 0.01, 0]) rotate([90, 0, 180]) window(3.0, 6.2, 4.1);
    for (s = [-1, 1]) translate([ft(BXC + s * 4.5), ft(W + 1.5), 0]) rotate([0, 0, -s * 45]) translate([0, 0.02, 0]) rotate([90, 0, 180]) window(2.4, 6.2, 4.1);
}
module vents() for (x = [55.2, 88.0]) paint("trim") {
    translate([ft(x), ft(W / 2), ft(21.5)]) cylinder(h = ft(2.2), d = ft(1.35), $fn = 20);
    translate([ft(x), ft(W / 2), ft(23.7)]) cylinder(h = ft(0.6), d1 = ft(2.2), d2 = ft(0.4), $fn = 20);
}


// =====================================================================
//  INTERIOR - from B-1626 (rooms, seating, counter, toilets, scale, coal room).  Plan notes:
//  passenger rooms plaster walls and ceilings, maple floors; smoking room seats 9, waiting room
//  seats 44; freight room 3/4 in shiplap on the outside walls to 7 ft, no ceiling, 5 in concrete
//  floor.  ESTIMATE: ceiling height (11 ft), bench and counter details, stove and heater sizes,
//  exact toilet and passage partitions.  Frame walls 0.5 ft, partitions 0.4 ft.
// =====================================================================
C1 = 12.0;                 // ceilings, passenger rooms (ESTIMATE, 11 ft above the floor)
C2 = FTOP - 0.9;           // freight room: no ceiling, open to the roof boards
XS = LF + 12.5;  XW = XS + 15.0;                      // smoking | middle | waiting partitions (62.0, 77.0)
// rooms: [x0, x1, y0, y1, floor, ceiling]
R_SMOKE = [LF + 0.5, XS - 0.2, 0.5, W - 0.5, FLOOR, C1];
R_MEN   = [XS + 0.6, XS + 6.8, -2.5, 5.0, FLOOR, C1];
R_WOM   = [XS + 8.2, XW - 0.6, -2.5, 5.0, FLOOR, C1];
R_PASS  = [XS + 0.2, XW - 0.2, 5.4, 11.6, FLOOR, C1];
R_TICK  = [XS + 0.2, XW - 0.2, 12.0, W - 0.5, FLOOR, C1];
R_WAIT  = [XW + 0.2, X1 - 0.5, 0.5, W - 0.5, FLOOR, C1];
R_FRT   = [0.5, 42.8, FY + 0.5, FY + FW - 0.5, FLOOR, C2];
R_COAL  = [43.2, LF - 0.4, FY + 0.5, 11.0, FLOOR, C2];
ROOMS = [R_SMOKE, R_MEN, R_WOM, R_PASS, R_TICK, R_WAIT, R_FRT, R_COAL];
// openings between rooms: [x0, x1, y0, y1, z0, z1]
INNER = [[XS - 0.3, XS + 0.3, 7.0, 10.0, FLOOR, FLOOR + 7],          // smoking room - passage
         [XW - 0.3, XW + 0.3, 7.0, 10.0, FLOOR, FLOOR + 7],          // passage - waiting room
         [XS + 2.4, XS + 5.0, 4.8, 5.6, FLOOR, FLOOR + 7],           // passage - men's toilet
         [XS + 10.0, XS + 12.6, 4.8, 5.6, FLOOR, FLOOR + 7],         // passage - women's toilet
         [XS + 5.0, XS + 8.0, 11.4, 12.2, FLOOR + 3.3, FLOOR + 5.8],  // ticket window to the passage
         [XW - 0.3, XW + 0.3, 13.5, 16.3, FLOOR, FLOOR + 7],         // ticket office - waiting room
         [BXC - 5.4, BXC + 5.4, W - 0.6, W + 0.2, FLOOR, C1 - 0.5],   // ticket office - bay
         [LF - 0.6, LF + 0.6, 19.5, 22.3, FLOOR, FLOOR + 7.5],       // freight room - smoking room
         [42.6, 43.4, 6.0, 9.0, FLOOR, FLOOR + 7]];                  // freight room - coal room
BAYPTS = [[-6, 0], [6, 0], [3, 3], [-3, 3]];
module rbox(r, g = 0) translate([ft(r[0] - g), ft(r[2] - g), ft(r[4])]) cube([ft(r[1] - r[0] + 2 * g), ft(r[3] - r[2] + 2 * g), ft(r[5] - r[4])]);
module bay_void(top = C1) translate([ft(BXC), ft(W - 0.3), ft(FLOOR)]) linear_extrude(ft(top - FLOOR))
    offset(delta = -ft(0.4)) polygon([for (p = BAYPTS) [ft(p[0]), ft(p[1] + (p[1] > 0 ? 0.3 : 0))]]);
module room_voids() { for (r = ROOMS) rbox(CUTAWAY ? [r[0], r[1], r[2], r[3], r[4], 30] : r); bay_void(CUTAWAY ? 30 : C1); }
module cut_box(w, z0, h) translate([-ft(w / 2), ft(z0), -ft(1.6)]) cube([ft(w), ft(h), ft(1.62)]);
module all_cuts() {
    for (o = WINS)  on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) cut_box(o[2], o[4], o[3]);
    for (o = DOORS) on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) cut_box(o[2], FLOOR, o[3] + (o[4] == 2 ? 0 : 1.3));
    for (c = INNER) rbox(c);
    translate([ft(BXC), ft(W + 3) + 0.01, 0]) rotate([90, 0, 180]) cut_box(3.0, 4.1, 6.2);
    for (s = [-1, 1]) translate([ft(BXC + s * 4.5), ft(W + 1.5), 0]) rotate([0, 0, -s * 45]) translate([0, 0.02, 0]) rotate([90, 0, 180]) cut_box(2.4, 4.1, 6.2);
}
module lining(r, wall = "plaster", flr = "floor", ceil = true) {
    paint(wall) difference() { rbox(r); rbox([r[0], r[1], r[2], r[3], r[4] - 1, r[5] + 1], -0.06); all_cuts(); }
    paint("trim") difference() { rbox([r[0], r[1], r[2], r[3], r[4], r[4] + 0.6]); rbox([r[0], r[1], r[2], r[3], r[4] - 1, r[5] + 1], -0.1); all_cuts(); }   // baseboard
    paint(flr) rbox([r[0], r[1], r[2], r[3], r[4], r[4] + 0.06]);
    if (ceil && !CUTAWAY) paint("plaster") rbox([r[0], r[1], r[2], r[3], r[5] - 0.08, r[5]]);
}
// ---- fittings ----
module bench(x0, len, y, s) paint("oak") translate([ft(x0), ft(y), ft(FLOOR)]) mirror([0, s > 0 ? 0 : 1, 0]) {
    for (x = [0, len - 0.2]) cube([ft(0.2), ft(1.6), ft(1.45)]);
    translate([0, 0, ft(1.35)]) cube([ft(len), ft(1.6), ft(0.12)]);
    cube([ft(len), ft(0.12), ft(3.0)]);
    translate([0, ft(1.45), ft(0.2)]) cube([ft(len), ft(0.1), ft(1.15)]);
}
module bench_y(y0, len, x, s) translate([ft(x), ft(y0), 0]) rotate([0, 0, 90]) bench(0, len, 0, -s);
module double_bench(x0, len, y) { bench(x0, len, y, -1); bench(x0, len, y, 1); }   // back to back on y
module stove(x, y, ceil) {
    paint("iron") translate([ft(x), ft(y), ft(FLOOR)]) {
        translate([-ft(1), -ft(1), 0]) cube([ft(2), ft(2), ft(0.8)]);
        cylinder(r = ft(0.8), h = ft(3.6), $fn = 24);
        translate([0, 0, ft(3.6)]) sphere(r = ft(0.8), $fn = 24);
        cylinder(r = ft(0.25), h = ft(ceil - FLOOR), $fn = 12);
    }
    paint("iron") translate([ft(x - 1.4), ft(y - 1.4), ft(FLOOR)]) cube([ft(2.8), ft(2.8), ft(0.03)]);
}
module lamp(x, y, ceil) if (!CUTAWAY) paint("brass") {
    translate([ft(x), ft(y), ft(ceil - 3)]) cylinder(r = ft(0.05), h = ft(3), $fn = 8);
    translate([ft(x), ft(y), ft(ceil - 3.2)]) cylinder(r1 = ft(0.15), r2 = ft(0.6), h = ft(0.3), $fn = 16);
}
module toilet(x, y) paint("porcelain") { fbox(x - 0.7, y, FLOOR, 1.4, 1.0, 1.4); fbox(x - 0.8, y - 0.1, FLOOR + 1.6, 1.6, 0.5, 1.8); }
module interior() {
    lining(R_SMOKE); lining(R_MEN, flr = "porcelain"); lining(R_WOM, flr = "porcelain"); lining(R_PASS); lining(R_TICK); lining(R_WAIT);
    lining(R_FRT, wall = "shiplap", flr = "concrete", ceil = false); lining(R_COAL, wall = "concrete", flr = "concrete", ceil = false);
    // smoking room (seats 9): benches on the town wall and the freight-end wall, heater, lamp
    bench(LF + 4.0, 7.0, 0.6, 1);
    bench_y(14.0, 9.0, LF + 0.6, 1);
    stove(LF + 2.8, 6.0, C1);
    lamp(LF + 6.2, 13, C1);
    // toilets and passage (drinking fountain, "bubbling cup")
    toilet(XS + 3.7, -2.4); toilet(XS + 11.3, -2.4);
    paint("porcelain") fbox(XS + 7.0, 5.5, FLOOR, 1.0, 0.8, 3.0);
    lamp(XS + 7.5, 8.5, C1);
    // ticket office: counter at the ticket window, operator's table in the bay, safe, stove, chair
    paint("oak") { fbox(XS + 1.0, 12.1, FLOOR, 12.5, 2.0, 3.4);                        // ticket counter
                   fbox(BXC - 3.0, W + 1.0, FLOOR + 2.4, 6.0, 1.6, 0.15);              // operator's table
                   for (x = [BXC - 2.8, BXC + 2.6]) fbox(x, W + 1.1, FLOOR, 0.2, 1.4, 2.4);
                   fbox(BXC - 0.7, W - 1.6, FLOOR, 1.4, 1.4, 1.5); fbox(BXC - 0.7, W - 1.7, FLOOR + 1.5, 1.4, 0.15, 1.6); }  // chair
    paint("iron") fbox(XS + 0.8, W - 3.0, FLOOR, 2.0, 2.0, 3.2);                       // safe
    stove(74.1, 16.0, C1);
    lamp(XS + 7.5, 19, C1);
    // waiting room (seats 44): two double benches along the track, wall bench, stove, clock, lamps
    double_bench(XW + 4.0, 14.0, 7.5);
    double_bench(XW + 4.0, 14.0, 18.0);
    bench(XW + 4.0, 14.0, 0.6, 1);
    paint("oak") translate([ft(XW + 0.25), ft(15.0), ft(FLOOR + 8.3)]) rotate([0, 90, 0]) cylinder(r = ft(0.9), h = ft(0.25), $fn = 32);
    lamp(XW + 7, 7, C1); lamp(XW + 7, 19, C1); lamp(XW + 17, 13, C1);
    // freight & baggage room: platform scale (B-1626), crates, barrels, trucks; coal room: coal
    paint("iron") { fbox(14.0, 9.5, FLOOR, 7.0, 9.0, 0.25); fbox(20.6, 9.5, FLOOR, 0.4, 0.4, 4.2); fbox(20.0, 9.3, FLOOR + 4.0, 1.4, 0.3, 0.6); }
    paint("crate") { for (i = [0 : 3]) fbox(2.0 + i * 3.2, FY + 0.8, FLOOR, 2.8, 3, 2.6);
                     fbox(2.5, FY + 1.0, FLOOR + 2.6, 2.4, 2.6, 2.0);
                     for (j = [0 : 2]) translate([ft(36.0 + j * 2.3), ft(FY + FW - 2.0), ft(FLOOR)]) cylinder(r = ft(1), h = ft(3), $fn = 20); }
    paint("coal") hull() { fbox(43.6, FY + 0.8, FLOOR, 5.4, 6.0, 0.1); fbox(45.5, FY + 2.0, FLOOR, 2.0, 2.5, 3.0); }
    lamp(10, 13, C2); lamp(30, 13, C2);
}

module shell() {
    depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-12, X1 + 40, 14, 0.6]);
    paint("foundation") fbox(LF - 0.1, -0.1, 0.5, LP + 0.2, W + 0.2, 0.5);        // cement base to the floor
    op_bay();
    vents();
    // freight & baggage room: flat roof over the full width, corner columns, wall pilasters
    flat_roof(0, LF, 0, W, [1, 0]);
    for (x = [0.8, LF - 0.8], y = [0.8, W - 0.8]) column(x, y);
    for (x = [19.9, 29.7]) pilaster(x, FY + FW, 1);
    for (x = [16.0, 40.0]) pilaster(x, FY, 0);
    // pavilion at the waiting-room end: 4 columns, flat roof
    flat_roof(X1, X1 + 23.0, 2.0, W - 2.0, [0, 1]);
    for (x = [X1 + 1.0, X1 + 22.1], y = [3.9, W - 3.9]) column(x, y);
}
module milton() {
    if (INTERIOR) {
        difference() { shell(); color("#6A5A48") { room_voids(); all_cuts(); } }
        interior();
    } else shell();
}

if (AS_BUILT) translate([ft(X1 + 23.0), 0, 0]) mirror([1, 0, 0]) milton();
else milton();
