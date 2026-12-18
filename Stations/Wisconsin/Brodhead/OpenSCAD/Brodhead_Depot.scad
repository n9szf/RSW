// =====================================================================
//  MILWAUKEE ROAD (C.M.&St.P.) - BRODHEAD, WIS. FREIGHT AND PASSENGER DEPOT (1881)
//  Mineral Point Division (Janesville - Brodhead - Monroe), now the WSOR.
//  Stands: 1108 1st Center Ave - Brodhead Historical Society Depot Museum (since 1981).
//  Rib Side Works, 26 Nov 2026, rev 2 (hand-built - do not regenerate).
//
//  SOURCES (no album sheet or MPL plan exists for this depot):
//   - Sanborn maps, Library of Congress sanborn09509 (public domain):
//       1887 / 1900: "Freight & Passgr Depot (Veneered)" - brick veneer on frame,
//         1 storey, shingle roof, about 30 x 103 ft, three-sided bay on the
//         NORTH (track) side about 31 ft from the WEST end; platforms both sides.
//       1915: same building, wall height "16'", plus a 1-storey FRAME addition
//         about 29 x 30 ft on the EAST end (not on the 1900 sheet), with a
//         3 ft high freight platform on its south side.
//   - NRHP 84000724 (Brodhead commercial district, map no. 1): cream brick, now
//     painted yellow; frame covered with one layer of brick; gently pitched gable
//     roof, widely projecting eaves on large wooden brackets; stilted segmental
//     brick hoods over every opening; three round-headed windows in the west
//     gable; one window in the east gable; bay window on the north wall.
//   - Brodhead Historical Society photo, c.1914 looking east (item 9571): west
//     gable - triple round-arched window, "BRODHEAD" board below it, a second
//     board above that, brackets under the rake, chimney near the west end.
//     Roof pitch measured from it about 7 in 12. Photos are private reference.
//   - Monroe Times: rebuilt after a July 1881 fire with ladies' and men's waiting
//     rooms, telegraph office, baggage room and freight room. Tracks on the north
//     side (Tom, 25 Nov 2026).
//  KNOWN: footprint, 1 storey, 16 ft walls, bay position, gable windows, roof type,
//   brackets, brick veneer, cream brick, the east frame addition and its dates.
//  ESTIMATE: roof pitch (from the photo), 5 ft eaves, room order, every side-wall
//   window and door position, second chimney, the addition's roof and doors,
//   trim colours. The 2017-18 "Knight addition" (museum) is NOT modelled.
//  ERA: 1887 = as built (default)  |  1915 = with the east frame addition
//       2026 = museum today: yellow paint, frame addition kept (ESTIMATE).
//  x along the track from the WEST end, y = 0 town (south) side, +y north = track.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//
//  Rev 3 (17 Dec 2026): INTERIOR.  18 Dec: board lining inside the brick walls; gable windows off with the roof.  SHOW_INTERIOR (off by default, so prints are unchanged), SHOW_CEILING,
//  SHOW_ROOF.  Brodhead_Depot_inside.scad = roof and ceiling off (G) for the 3D viewer.
//   KNOWN: the agent's office from the Brodhead Historical Society photo "Interior of the Brodhead Depot"
//   (item 9576, undated, c.1905-15; private reference): beadboard walls and ceiling, vertical-board
//   wainscot, office the full depth of the building with the bay at the track end, operator's table
//   across the bay, roll-top desk on the west wall by the bay, low drawer cabinet on the west wall,
//   long counter on the east wall with a wall cupboard (lamp on top) and pigeonholes at the town end,
//   pot-belly stove with its pipe straight up, Windsor chairs, wood floor, drop lights.
//   Rooms (1881 news report): ladies' waiting room, men's waiting room, telegraph office, baggage room,
//   freight room.
//   ESTIMATE: partition places (from the doors and windows: ladies 0-24.5, office 24.5-36.5, men's
//   36.5-52, baggage 52-62, freight 62-103), ceiling 13 ft clear, every fitting outside the office,
//   ticket windows into both waiting rooms, office door from the ladies' room, colours.
//   No toilets inside (none on the Sanborns - privies in 1887).  Today's museum displays are not modelled;
//   the 2026 file shows the same railroad fit-out with the bay gone.
// =====================================================================
// interior paints - declared before the include so the PAINTS list below can see them (ESTIMATE colours)
COL_FLOOR = "#9A7652";   // maple / fir floor
COL_PLAST = "#DCD5C1";   // painted beadboard walls and ceiling (light, as in the office photo)
COL_WOOD  = "#7A4E2C";   // varnished oak: benches, counters, desks, wainscot
COL_IRON  = "#2F2D2B";   // stoves, pipes, safe, scale
COL_LAMP  = "#F2E6B8";
SHOW_INTERIOR = false;   // rooms and fittings (for the headset and renders, not for printing)
SHOW_CEILING  = true;    // false to look down into the rooms
SHOW_ROOF     = true;
SCALE = 29;
ERA = is_undef(ERA_SET) ? 1887 : ERA_SET;      // Brodhead_Depot_2026.scad sets ERA_SET = 2026; or -D ERA=1915
include <../../../_common/rsw_depot.scad>

PRESENT = ERA >= 2000;
ADDN = ERA >= 1915;
// Colours as built: natural cream brick (NRHP); trim, roof and doors are the MR defaults
// (ESTIMATE - no colour photo).  Today's colours are in Brodhead_Depot_2026.scad.
// Plain "#hex" lines so make_glb.py can read them.
COL_BRICK = "#D8C9A3";
COL_TRIM  = "#55585A";
COL_SASH  = "#55585A";
COL_BODY  = "#BDBDB6";   // east addition siding
COL_ROOF  = "#4E4A46";
COL_STONE = "#B9B0A0";   // sills, water table
COL_DOOR  = "#4A2E1C";
FLOOR = 1.5;
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["floor", COL_FLOOR], ["plaster", COL_PLAST], ["wood", COL_WOOD],
          ["iron", COL_IRON], ["lamp", COL_LAMP]];
IW = 0.9;                // wall thickness inside (brick veneer on a frame)
CEIL = 14.5;             // ceiling (13 ft clear) - ESTIMATE
P1 = 24.5; P2 = 36.5; P3 = 52; P4 = 62;   // partitions (ESTIMATE): ladies | office | men's | baggage | freight

L = 103;  W = 30;  PLATE = 16;  RISE = 0.58;  OV = 5;  RAKE = 3;
RIDGE = PLATE + RISE * W / 2;
// rooms (ESTIMATE from the openings): ladies 0-24, office 24-36 (bay), men's 36-52, baggage 52-62, freight 62-103
AL = 29;  AW = 30;  AFLOOR = 3;  APLATE = 12;  ARISE = 0.44;  // east frame addition (Sanborn 1915; Street View today)

BLOCKS = [[0, L, 0, W, PLATE, RISE, 5, OV, 2]];

// segmental (stilted) windows: [x, side, w, h(to springing), sill]   sides: 0 town (S), 1 track (N), 2 west end, 3 east end
WH = 7.5;  WS = 3.2;
// Track side MEASURED from two Street View stills (bearings + 103 ft length): win 6, door 13.5,
// win 20.7, [27.1, 31.5 today = where the bay was], door 38.8, win 46.4, wide arched door 57.4.
// Town side: ESTIMATE (hidden behind loco 781) - same rhythm as the track side.
WINS = concat(
  [[6, 1, 3, WH, WS], [20.7, 1, 3, WH, WS], [46.4, 1, 3, WH, WS]],
  ERA >= 2000 ? [[27.1, 1, 3, WH, WS], [31.5, 1, 3, WH, WS]] : [],
  [[6, 0, 3, WH, WS], [20.7, 0, 3, WH, WS], [27.1, 0, 3, WH, WS], [31.5, 0, 3, WH, WS], [46.4, 0, 3, WH, WS]],
  [[5, 2, 3, WH, WS], [15, 2, 3, WH, WS], [25, 2, 3, WH, WS]]);                                                  // west end: three (Street View)
// doors: [x, side, w, h, type]  type 0 passenger, 1 baggage double, 2 freight slider
DOORS = concat(
  [[13.5, 1, 3.5, 8.5, 0], [38.8, 1, 3.5, 8.5, 0], [57.4, 1, 6.5, 9, 1]],
  ERA >= 2000 ? [] : [[76, 1, 8, 9, 2], [92, 1, 8, 9, 2]],                                                       // freight doors (ESTIMATE; wall is blank today)
  [[13.5, 0, 3.5, 8.5, 0], [38.8, 0, 3.5, 8.5, 0], [57.4, 0, 6.5, 9, 1], [84, 0, 8, 9, 2]],
  ADDN ? [] : [[15, 3, 7, 9, 2]]);                                                                               // east end (covered by the addition)
BAY = [30.5, 11, 3.5];        // centre from west end, width at the wall, depth (Sanborn 1887-1915; gone today)
CHIMS = [[29, W / 2, RIDGE + 3.5]];                                                                              // one chimney near the office (Street View)

// ---- walls, foundation, water table ----
module walls() {
    paint("brick") difference() {
        union() {
            fbox(0, 0, 0.5, L, W, PLATE - 0.5);
            if (SHOW_ROOF) for (x = [0, L - 0.8]) translate([ft(x), 0, ft(PLATE)]) rotate([90, 0, 90])
                linear_extrude(ft(0.8)) polygon([[0, 0], [ft(W), 0], [ft(W / 2), ft(RISE * W / 2)]]);
        }
        openings_cut();
        if (SHOW_INTERIOR) inside_cut();
    }
    paint("foundation") fbox(-0.2, -0.2, 0, L + 0.4, W + 0.4, 0.5);
    paint("stone") difference() { fbox(-0.25, -0.25, 0.5, L + 0.5, W + 0.5, 0.9); openings_cut(); }
    paint("brick") difference() { fbox(-0.25, -0.25, PLATE - 1.0, L + 0.5, W + 0.5, 0.5);   // corbel course under the eave
                                  fbox(0.5, 0.5, PLATE - 1.1, L - 1, W - 1, 0.7); }   // a ring (was a slab - floored over the rooms)
    if (SHOW_ROOF) for (x = [0, L - 0.8]) paint("brick")                             // belt at the gable base
        fbox(x - (x == 0 ? 0.25 : 0), -0.25, PLATE, 1.05, W + 0.5, 0.35);
}

// ---- openings ----
function seg_r(w) = w * 0.75;
function seg_zc(w, h, sill) = sill + h - sqrt(pow(seg_r(w), 2) - pow(w / 2, 2));
module seg_shape(w, h, sill, grow = 0) {
    translate([-ft(w / 2 + grow), ft(sill - grow)]) square([ft(w + 2 * grow), ft(h + grow)]);
    intersection() {
        translate([0, ft(seg_zc(w, h, sill))]) circle(ft(seg_r(w) + grow), $fn = 64);
        translate([-ft(w / 2 + grow), ft(sill + h)]) square([ft(w + 2 * grow), ft(3)]);
    }
}
module face(x, side) on_face(BLOCKS[0], x, side) children();
GZ = PLATE + 1.2;                                     // gable window sill
module rnd_shape(w, h) { translate([-ft(w / 2), ft(GZ)]) square([ft(w), ft(h)]); translate([0, ft(GZ + h)]) circle(ft(w / 2), $fn = 40); }
GW = 1.6;  GH = 3.4;  GDX = 2.3;                      // west gable arcade (photo)
module openings_cut() {
    for (o = WINS) face(o[0], o[1]) translate([0, 0, -ft(2)]) linear_extrude(ft(3)) seg_shape(o[2], o[3], o[4]);
    for (o = DOORS) face(o[0], o[1]) translate([0, 0, -ft(2)]) linear_extrude(ft(3))
        if (o[4] == 2) translate([-ft(o[2] / 2), ft(FLOOR)]) square([ft(o[2]), ft(o[3])]);
        else seg_shape(o[2], o[3], FLOOR);
    if (ERA < 2000) translate([ft(BAY[0] - BAY[1] / 2 + 0.6), ft(W - 1.5), ft(SHOW_INTERIOR ? FLOOR - 0.01 : FLOOR + 1)])
        cube([ft(BAY[1] - 1.2), ft(2.5), ft(SHOW_INTERIOR ? BAY_TOP - FLOOR : 10)]);
    for (dx = [-GDX, 0, GDX]) face(W / 2 + dx, 2) translate([0, 0, -ft(2)]) linear_extrude(ft(3)) rnd_shape(GW, GH);
    face(W / 2, 3) translate([0, 0, -ft(2)]) linear_extrude(ft(3)) rnd_shape(2.4, GH);
}

module seg_window(w, h, sill) {
    paint("glass") translate([0, 0, ft(0.45)]) linear_extrude(ft(0.06)) seg_shape(w, h, sill);
    paint("sash") translate([0, 0, ft(0.4)]) linear_extrude(ft(0.15)) {
        difference() { seg_shape(w, h, sill); seg_shape(w - 0.5, h - 0.25, sill + 0.25); }
        translate([-ft(w / 2), ft(sill + h * 0.55)]) square([ft(w), ft(0.15)]);
        translate([-ft(0.06), ft(sill)]) square([ft(0.12), ft(h + 1)]);
    }
    hood(w, h, sill);
    paint("stone") translate([-ft(w / 2 + 0.3), ft(sill - 0.35), 0]) cube([ft(w + 0.6), ft(0.35), ft(0.3)]);
}
module hood(w, h, sill) paint("brick") linear_extrude(ft(0.25)) difference() {   // stilted segmental brick hood
    union() {
        intersection() {
            translate([0, ft(seg_zc(w, h, sill))]) circle(ft(seg_r(w) + 0.7), $fn = 64);
            translate([-ft(w / 2 + 0.7), ft(sill + h - 0.5)]) square([ft(w + 1.4), ft(4)]);
        }
        for (s = [-1, 1]) translate([s * ft(w / 2 + 0.35) - ft(0.35), ft(sill + h - 1.2)]) square([ft(0.7), ft(1.2)]);
    }
    seg_shape(w, h, sill);
}
module slider(w, h) {
    paint("doors") translate([-ft(w / 2), ft(FLOOR), ft(0.4)]) cube([ft(w), ft(h), ft(0.15)]);
    paint("trim") {
        translate([-ft(w / 2 + 0.5), ft(FLOOR + h + 0.1), 0]) cube([ft(2 * w + 0.6), ft(0.3), ft(0.3)]);
        for (k = [0, 1]) translate([-ft(w / 2) + k * ft(w - 0.3), ft(FLOOR), ft(0.55)]) cube([ft(0.3), ft(h), ft(0.12)]);
        hull() { translate([-ft(w / 2), ft(FLOOR), ft(0.55)]) cube([ft(0.3), ft(0.3), ft(0.12)]);
                 translate([ft(w / 2 - 0.3), ft(FLOOR + h - 0.3), ft(0.55)]) cube([ft(0.3), ft(0.3), ft(0.12)]); }
    }
}
module seg_door(w, h, type) {
    if (type == 2) {
        slider(w, h);
        paint("stone") translate([-ft(w / 2 + 0.6), ft(FLOOR + h + 0.4), 0]) cube([ft(w + 1.2), ft(0.6), ft(0.3)]);
    } else {
        paint("doors") translate([0, 0, ft(0.4)]) linear_extrude(ft(0.12)) seg_shape(w, h, FLOOR);
        paint("glass") translate([-ft(w / 2 - 0.25), ft(FLOOR + h - 0.1), ft(0.45)]) cube([ft(w - 0.5), ft(1), ft(0.1)]);
        if (type == 1) paint("trim") translate([-ft(0.07), ft(FLOOR), ft(0.5)]) cube([ft(0.14), ft(h - 0.2), ft(0.1)]);
        hood(w, h, FLOOR);
    }
}

// ---- operator's bay (track side) ----
BAY_H = 12.5;  BAY_TOP = BAY_H - 0.6;          // bay walls up to 12.5 ft; inside ceiling of the bay
function bay_pts(ext = 0) = let (w = BAY[1], d = BAY[2])
    concat(ext ? [[-w / 2, -ext], [w / 2, -ext]] : [], [[w / 2, 0], [w / 2 - d * 0.7, d], [-w / 2 + d * 0.7, d], [-w / 2, 0]]);
module bay_poly(p) polygon([for (q = p) [ft(q[0]), ft(q[1])]]);
// the three window places of the bay: i = 0 front, -1 / 1 the angled sides
module bay_face(i) let (x = BAY[0], w = BAY[1], d = BAY[2], ang = atan2(d, d * 0.7)) {
    if (i == 0) translate([ft(x), ft(W + d - 0.2), 0]) rotate([90, 0, 180]) children();
    else translate([ft(x + i * (w / 2 - d * 0.35)), ft(W - 0.2 + d / 2), 0]) rotate([0, 0, i * (90 - ang)]) rotate([90, 0, 180]) children();
}
function bay_ww(i) = let (w = BAY[1], d = BAY[2]) i == 0 ? w - 2 * d * 0.7 - 1.4 : sqrt(pow(d, 2) + pow(d * 0.7, 2)) - 1.3;
module op_bay() {
    x = BAY[0]; w = BAY[1]; d = BAY[2];
    paint("brick") difference() {
        translate([ft(x), ft(W - 0.2), ft(0.5)]) linear_extrude(ft(BAY_H - 0.5)) bay_poly(bay_pts());
        if (SHOW_INTERIOR) {
            translate([ft(x), ft(W - 0.2), ft(FLOOR)]) linear_extrude(ft((SHOW_ROOF ? BAY_TOP : BAY_H + 0.5) - FLOOR)) offset(delta = -ft(0.6)) bay_poly(bay_pts(3));
            for (i = [-1 : 1]) bay_face(i) translate([0, 0, -ft(1.5)]) linear_extrude(ft(2)) seg_shape(bay_ww(i), WH, WS);
        }
    }
    paint("stone") translate([ft(x), ft(W - 0.2), ft(0.5)]) linear_extrude(ft(0.9)) difference() {
        offset(delta = ft(0.25)) bay_poly(bay_pts()); if (SHOW_INTERIOR) offset(delta = -ft(0.6)) bay_poly(bay_pts(3)); }
    if (SHOW_ROOF) paint("roof") translate([ft(x), ft(W - 0.2), ft(BAY_H)]) linear_extrude(ft(1.4), scale = 0.2)
        polygon([for (p = bay_pts()) [ft(p[0] * 1.1), ft(p[1] * 1.2)]]);
    for (i = [-1 : 1]) bay_face(i) translate([0, 0, -0.02]) seg_window(bay_ww(i), WH, WS);
}

// ---- roof and brackets ----
module gable_roof(x0, l, y0, w, plate, rise, ov, rake) {
    ridge = plate + rise * w / 2;
    paint("roof") for (s = [0, 1]) hull() {
        fbox(x0 - rake, s ? y0 + w + ov - 0.1 : y0 - ov, plate - ov * rise, l + 2 * rake, 0.1, 0.5);
        fbox(x0 - rake, y0 + w / 2 - 0.05, ridge, l + 2 * rake, 0.1, 0.5);
    }
    paint("trim") {
        for (s = [0, 1]) fbox(x0 - rake, s ? y0 + w + ov - 0.3 : y0 - ov - 0.2, plate - ov * rise - 0.8, l + 2 * rake, 0.5, 0.9);
        for (x = [x0 - rake, x0 + l + rake - 0.4], s = [0, 1]) hull() {
            fbox(x, s ? y0 + w + ov - 0.3 : y0 - ov, plate - ov * rise - 0.7, 0.4, 0.3, 0.7);
            fbox(x, y0 + w / 2 - 0.15, ridge - 0.3, 0.4, 0.3, 0.7);
        }
    }
}
module bracket(o) paint("trim") linear_extrude(ft(0.5), center = true)    // large scrolled bracket, outward in +x
    polygon([[0, 0], [0, ft(4)], [ft(o - 0.4), ft(4)], [ft(o - 0.4), ft(3.4)], [ft(o * 0.4), ft(2.6)], [ft(o * 0.22), ft(1.2)], [ft(0.45), ft(0.3)]]);
module brackets() {
    zb = PLATE - OV * RISE - 3.9;
    for (x = [3.5 : 7 : L - 2]) {                                                // about 7 ft apart (Street View)
        if (ERA >= 2000 || abs(x - BAY[0]) > BAY[1] / 2 + 0.3) translate([ft(x), ft(W), ft(zb)]) rotate([90, 0, 90]) bracket(OV);
        translate([ft(x), 0, ft(zb)]) rotate([90, 0, -90]) bracket(OV);
    }
    if (SHOW_ROOF) for (y = [3, 8.5, W - 8.5, W - 3], e = [0, 1]) if (!(e == 1 && ADDN))   // rake brackets
        translate([e ? ft(L) : 0, ft(y), ft(PLATE + RISE * min(y, W - y) - 3.6)])
            rotate([90, 0, e ? 0 : 180]) scale([RAKE / OV, 1, 1]) bracket(OV);
}

// ---- station boards on the west gable (photo); board on the east gable until the addition ----
BOARD = ERA >= 2000 ? "sash" : "stone";               // white board, dark letters
module boards(e) face(W / 2, e ? 3 : 2) {
    paint(BOARD) translate([-ft(5.5), ft(PLATE - 2.6), 0]) cube([ft(11), ft(1.7), ft(0.25)]);
    paint("doors") translate([0, ft(PLATE - 2.25), ft(0.25)]) linear_extrude(ft(0.08))
        text("BRODHEAD", size = ft(1.0), font = "Liberation Sans:style=Bold", halign = "center");
    if (!e) paint(BOARD) translate([-ft(4.5), ft(PLATE - 0.4), 0]) cube([ft(9), ft(0.9), ft(0.2)]);
}

// ---- east frame addition (Sanborn: not in 1900, there by 1915) ----
// 1915: frame, drop siding, freight sliders, 3 ft platform on the south side (Sanborn).
// Today (Street View): re-sided in ribbed steel on a 3 ft concrete base, overhead garage door
// and one window in the east end, plain red trim.  Doors in 1915 are ESTIMATE.
module addition() {
    x0 = L;  now = ERA >= 2000;
    paint("foundation") fbox(x0, 0, 0, AL, AW, AFLOOR);
    paint("walls") difference() {
        union() {
            fbox(x0, 0, AFLOOR, AL, AW, APLATE - AFLOOR);
            if (SHOW_ROOF) translate([ft(x0 + AL - 0.5), 0, ft(APLATE)]) rotate([90, 0, 90])
                linear_extrude(ft(0.5)) polygon([[0, 0], [ft(AW), 0], [ft(AW / 2), ft(ARISE * AW / 2)]]);
        }
        if (!now) for (s = [0, 1]) translate([ft(x0 + AL / 2 - 4), s ? ft(AW - 1) : -ft(0.5), ft(AFLOOR + 0.2)]) cube([ft(8), ft(1.5), ft(7.5)]);
        if (now) { translate([ft(x0 + AL - 1), ft(4), ft(AFLOOR + 0.1)]) cube([ft(2), ft(9), ft(7.6)]);
                   translate([ft(x0 + AL - 1), ft(19), ft(AFLOOR + 4)]) cube([ft(2), ft(4), ft(2.6)]); }
    }
    if (!now) paint("trim") for (z = [AFLOOR + 0.6 : 0.6 : APLATE - 0.3]) for (s = [0, 1])   // drop siding lines
        fbox(x0, s ? AW : -0.06, z, AL, 0.06, 0.08);
    if (now) paint("walls") for (x = [x0 + 0.75 : 0.75 : x0 + AL - 0.3]) for (s = [0, 1])  // steel ribs
        fbox(x, s ? AW : -0.08, AFLOOR, 0.12, 0.08, APLATE - AFLOOR);
    paint("trim") for (xx = [x0, x0 + AL - 0.4], yy = [-0.1, AW - 0.3]) fbox(xx, yy, AFLOOR, 0.4, 0.4, APLATE - AFLOOR);
    if (!now) for (s = [0, 1]) translate([ft(x0 + AL / 2), s ? ft(AW) + 0.01 : -0.01, 0]) rotate([90, 0, s ? 180 : 0]) translate([0, ft(AFLOOR - FLOOR + 0.2), 0]) slider(8, 7.5);
    if (now) {
        paint("doors") fbox(x0 + AL - 0.45, 4, AFLOOR + 0.1, 0.1, 9, 7.6);                            // overhead door
        paint("sash")  for (z = [AFLOOR + 1.9 : 1.9 : AFLOOR + 7]) fbox(x0 + AL - 0.4, 4, z, 0.1, 9, 0.1);
        paint("trim")  { fbox(x0 + AL - 0.4, 3.6, AFLOOR, 0.15, 0.4, 8.1); fbox(x0 + AL - 0.4, 13, AFLOOR, 0.15, 0.4, 8.1); fbox(x0 + AL - 0.4, 3.6, AFLOOR + 7.7, 0.15, 9.8, 0.4); }
        paint("glass") fbox(x0 + AL - 0.45, 19, AFLOOR + 4, 0.1, 4, 2.6);
        paint("sash")  { fbox(x0 + AL - 0.4, 18.8, AFLOOR + 3.8, 0.15, 4.4, 0.2); fbox(x0 + AL - 0.4, 18.8, AFLOOR + 6.6, 0.15, 4.4, 0.2); fbox(x0 + AL - 0.4, 20.95, AFLOOR + 4, 0.15, 0.1, 2.6); }
        paint("foundation") fbox(x0 + AL, 4, AFLOOR - 0.4, 2, 9, 0.4);                                // dock ledge under the door
    }
    if (SHOW_ROOF) gable_roof(x0, AL, 0, AW, APLATE, ARISE, 2, 1.5);
    if (!now) paint("platform") fbox(x0 - 20, -10, 0, AL + 20, 10, AFLOOR);                         // 3 ft freight platform, south side
}

// ---- platform (track side brick/plank, town side walk) ----
module platform() paint("platform") { fbox(-15, W, 0, L + (ADDN ? AL : 0) + 30, 16, 0.6); fbox(-15, -10, 0, ADDN && ERA < 2000 ? L - 20 + 15 : L + (ADDN ? AL : 0) + 30, 10, 0.4); }


// =====================================================================
//  INTERIOR (Rev 3, 17 Dec 2026)
// =====================================================================
// hollow the walls: rooms up to the ceiling (or the plate with the ceiling off); freight room always open to the roof
module inside_cut() {
    top = SHOW_CEILING ? CEIL : PLATE + 0.05;
    fbox(IW, IW, FLOOR, P4 - IW, W - 2 * IW, top - FLOOR);
    fbox(P4 - 0.5, IW, FLOOR, L - IW - P4 + 0.5, W - 2 * IW, PLATE + 0.05 - FLOOR);
}
// partition along y at x, with gaps [y0, y1, z0, z1] (doorways from the floor, windows higher up)
module wall_x(x, gaps = [], t = 0.4) difference() {
    fbox(x - t / 2, IW, FLOOR, t, W - 2 * IW, (x < P4 + 0.1 && SHOW_CEILING ? CEIL : PLATE) - FLOOR);
    for (g = gaps) fbox(x - t, g[0], g[2], 2 * t, g[1] - g[0], g[3] - g[2]);
}
// board lining round a room from z0 to z1 (t thick), cut at its doors and windows.
// wainscot = the 4 ft varnished boards; liner = painted beadboard above it (the outside walls are brick
// veneer on a frame, so inside they are boarded like the office in the photo - not bare brick)
module wainscot(x0, x1) lining(x0, x1, FLOOR, FLOOR + 4.1, 0.1);
module liner(x0, x1, z1) lining(x0, x1, FLOOR + 4.0, z1, 0.05);
module lining(x0, x1, z0, z1, t) difference() {
    fbox(x0, IW, z0, x1 - x0, W - 2 * IW, z1 - z0);
    fbox(x0 + t, IW + t, z0 - 0.1, x1 - x0 - 2 * t, W - 2 * IW - 2 * t, z1 - z0 + 0.2);
    for (o = WINS)  face(o[0], o[1]) translate([-ft(o[2]) / 2, ft(o[4]), -ft(1.5)]) cube([ft(o[2]), ft(o[3]), ft(1.6)]);
    for (o = DOORS) face(o[0], o[1]) translate([-ft(o[2]) / 2, ft(FLOOR - 0.1), -ft(1.5)]) cube([ft(o[2]), ft(o[3]), ft(1.6)]);
    for (g = PGAPS) fbox(g[0] - 0.6, g[1], FLOOR - 0.1, 1.2, g[2] - g[1], 7.6);
    if (ERA < 2000 && x0 < BAY[0] && x1 > BAY[0]) fbox(BAY[0] - BAY[1] / 2 + 0.6, W - 1.5, FLOOR - 0.1, BAY[1] - 1.2, 2, BAY_TOP - FLOOR + 0.2);   // the bay opening, full height (18 Dec)
}
// doorways in the partitions [x, y0, y1]
PGAPS = [[P1, 2.2, 5.7], [P3, 21, 24.5], [P4, 11, 17]];

// ---- furniture ----
// bench seat, solid end panels with rounded corners (as the Edgerton benches Tom chose), back toward -y in local terms
module bench_end() linear_extrude(ft(0.16)) offset(r = ft(0.12)) offset(delta = -ft(0.12))
    polygon([for (q = [[0, 0], [1.65, 0], [1.65, 1.55], [0.3, 1.55], [0.3, 3.1], [0, 3.1]]) [ft(q[1] == 0 ? q[0] : q[0]), ft(q[1])]]);
module bench_local(l) {                                     // x along the bench 0..l, back at y = 0, seat to y = 1.65
    for (x = [0, l - 0.16]) translate([ft(x), 0, 0]) rotate([90, 0, 90]) bench_end();
    fbox(0, 0.05, 1.42, l, 1.6, 0.14);                     // seat
    fbox(0, 1.45, 0.45, l, 0.1, 0.95);                     // front apron
    fbox(0, 0.05, 1.55, l, 0.12, 1.45);                    // back
    fbox(0, 0.0, 2.95, l, 0.26, 0.12);                     // top rail
}
module bench_x(x0, x1, yb, front) translate([ft(x0), ft(yb), ft(FLOOR)]) mirror([0, front < 0 ? 1 : 0, 0]) bench_local(x1 - x0);
module bench_double(x0, x1, yc) { bench_x(x0, x1, yc, 1); bench_x(x0, x1, yc, -1); }
module windsor(x, y, a = 0) translate([ft(x), ft(y), ft(FLOOR)]) rotate([0, 0, a]) {
    translate([0, 0, ft(1.45)]) cylinder(d = ft(1.45), h = ft(0.12), $fn = 24);
    for (q = [[0.45, 0.45], [-0.45, 0.45], [0.45, -0.45], [-0.45, -0.45]]) hull() {
        translate([ft(q[0] * 1.15), ft(q[1] * 1.15), 0]) cylinder(d = ft(0.1), h = 0.1, $fn = 8);
        translate([ft(q[0] * 0.8), ft(q[1] * 0.8), ft(1.45)]) cylinder(d = ft(0.1), h = 0.1, $fn = 8); }
    for (t = [-70 : 35 : 70]) translate([ft(0.6 * sin(t)), ft(-0.6 * cos(t)), ft(1.5)]) cylinder(d = ft(0.06), h = ft(1.3), $fn = 6);
    translate([0, 0, ft(2.8)]) rotate([0, 0, 180]) rotate_extrude(angle = 180, $fn = 24) translate([ft(0.62), 0]) square([ft(0.12), ft(0.14)]);
}
module potbelly(x, y, top) {                                // pot-belly stove on a sheet-iron pad, pipe straight up (photo)
    fbox(x - 1.6, y - 1.6, FLOOR - 0.04, 3.2, 3.2, 0.06);
    translate([ft(x), ft(y), ft(FLOOR)]) {
        for (a = [45 : 90 : 315]) rotate([0, 0, a]) translate([ft(0.6), 0, 0]) cylinder(d = ft(0.2), h = ft(0.6), $fn = 8);
        translate([0, 0, ft(0.5)]) cylinder(d = ft(1.6), h = ft(0.5), $fn = 24);
        translate([0, 0, ft(1.9)]) scale([1, 1, 1.25]) sphere(d = ft(1.9), $fn = 28);
        translate([0, 0, ft(3.0)]) cylinder(d1 = ft(1.3), d2 = ft(1.0), h = ft(0.8), $fn = 24);
        translate([0, 0, ft(3.8)]) cylinder(d = ft(1.25), h = ft(0.15), $fn = 24);
        cylinder(d = ft(0.55), h = ft(top - FLOOR), $fn = 16);
    }
}
module lamp(x, y, top) {                                     // drop light (cord and shade)
    paint("iron") translate([ft(x), ft(y), ft(top - 3)]) cylinder(d = ft(0.05), h = ft(3), $fn = 6);
    paint("iron") translate([ft(x), ft(y), ft(top - 3.3)]) cylinder(d1 = ft(1.2), d2 = ft(0.2), h = ft(0.35), $fn = 20);
    paint("lamp") translate([ft(x), ft(y), ft(top - 3.35)]) sphere(d = ft(0.45), $fn = 16);
}
module trunk(x, y, l = 3, w = 1.8, h = 2) { paint("wood") fbox(x, y, FLOOR, l, w, h); paint("iron") for (dx = [0.4, l - 0.6]) fbox(x + dx, y - 0.03, FLOOR, 0.2, w + 0.06, h + 0.03); }
module barrel(x, y) paint("wood") translate([ft(x), ft(y), ft(FLOOR)]) {
    cylinder(d1 = ft(1.7), d2 = ft(1.95), h = ft(1.4), $fn = 24); translate([0, 0, ft(1.4)]) cylinder(d1 = ft(1.95), d2 = ft(1.7), h = ft(1.4), $fn = 24); }
module crate(x, y, l, w, h) paint("wood") fbox(x, y, FLOOR, l, w, h);

module interior() {
    top = SHOW_CEILING ? CEIL : PLATE;
    // floors (one level; the bay too) and ceilings
    paint("floor") {
        fbox(IW, IW, FLOOR - 0.05, L - 2 * IW, W - 2 * IW, 0.06);
        if (ERA < 2000) translate([ft(BAY[0]), ft(W - 0.2), ft(FLOOR - 0.05)]) linear_extrude(ft(0.06)) offset(delta = -ft(0.6)) bay_poly(bay_pts(3));
    }
    if (SHOW_CEILING) paint("plaster") {
        fbox(IW, IW, CEIL - 0.1, P4 - IW, W - 2 * IW, 0.1);
        if (ERA < 2000) translate([ft(BAY[0]), ft(W - 0.2), ft(BAY_TOP - 0.1)]) linear_extrude(ft(0.1)) offset(delta = -ft(0.6)) bay_poly(bay_pts(3));
    }
    // partitions: beadboard, painted like the walls (photo)
    paint("plaster") {
        wall_x(P1, [[2.2, 5.7, FLOOR - 0.1, FLOOR + 7.5], [9.5, 12.5, FLOOR + 3.6, FLOOR + 6.6]]);   // ladies | office: door, ticket window
        wall_x(P2, [[9.5, 12.5, FLOOR + 3.6, FLOOR + 6.6]]);                                         // office | men's: ticket window
        wall_x(P3, [[21, 24.5, FLOOR - 0.1, FLOOR + 7.5]]);                                          // men's | baggage
        wall_x(P4, [[11, 17, FLOOR - 0.1, FLOOR + 8.5]], 0.3);                                       // baggage | freight (rough boards)
    }
    paint("plaster") { liner(IW, P1 - 0.2, top - 0.02); liner(P1 + 0.2, P2 - 0.2, top - 0.02); liner(P2 + 0.2, P3 - 0.2, top - 0.02); }
    paint("floor") {                                                   // baggage and freight rooms: plain fir boards to the plate
        lining(P3 + 0.2, P4 - 0.15, FLOOR, top - 0.02, 0.05); lining(P4 + 0.15, L - IW, FLOOR, PLATE - 0.02, 0.05);
    }
    paint("wood") {                                                    // wainscot and chair rail in the finished rooms
        wainscot(IW, P1 - 0.2); wainscot(P1 + 0.2, P2 - 0.2); wainscot(P2 + 0.2, P3 - 0.2);
        for (g = [[P1, 2.2, 5.7], [P3, 21, 24.5]], s = [-1, 1])           // door casings in the partitions
            for (y = [g[1] - 0.35, g[2]]) fbox(g[0] + s * 0.2 - (s < 0 ? 0.1 : 0), y, FLOOR, 0.1, 0.35, 7.85);
        for (x = [P1, P2], s = [-1, 1]) {                                 // ticket-window shelves and grilles, both sides
            fbox(x + (s < 0 ? -1.1 : 0.2), 9.3, FLOOR + 3.5, 0.9, 3.4, 0.12);
        }
    }
    paint("iron") for (x = [P1, P2], yy = [9.65 : 0.4 : 12.4]) fbox(x - 0.05, yy, FLOOR + 3.6, 0.1, 0.05, 3);   // brass / iron grille bars

    // ---- ladies' waiting room (0 - 24.5): west end, three windows ----
    paint("wood") {
        bench_x(1.3, 11.4, IW, 1);  bench_x(15.6, 24.0, IW, 1);                // town wall
        bench_x(1.3, 11.4, W - IW, -1);  bench_x(15.6, 24.0, W - IW, -1);      // track wall
        bench_double(5, 19, 15);                                                // middle, back to back
    }
    paint("iron") potbelly(12, 22.5, top);

    // ---- agent's office (24.5 - 36.5), from the photo ----
    paint("wood") {
        if (ERA < 2000) fbox(BAY[0] - 3.8, W - 0.4, FLOOR, 7.6, 2.4, 2.6);    // operator's table across the bay
        else fbox(BAY[0] - 3.8, W - IW - 2.4, FLOOR, 7.6, 2.4, 2.6);
        // roll-top desk on the west wall by the bay
        fbox(P1 + 0.2, W - IW - 6.2, FLOOR, 2.8, 5, 2.6);
        hull() { fbox(P1 + 0.2, W - IW - 6.2, FLOOR + 2.6, 1.0, 5, 1.6); fbox(P1 + 0.2, W - IW - 6.2, FLOOR + 2.6, 2.6, 5, 0.3); }
        fbox(P1 + 0.2, 7.6, FLOOR, 2.2, 6.6, 3.2);                            // drawer cabinet under the ladies' ticket window
        // long counter on the east wall, wall cupboard above it, pigeonholes at the town end
        fbox(P2 - 2.7, 1.2, FLOOR, 2.5, 22, 3.1);
        fbox(P2 - 1.7, 13.5, FLOOR + 5.4, 1.5, 4.2, 3.6);
        difference() { fbox(P2 - 1.3, 1.3, FLOOR + 3.25, 1.1, 5.4, 4.4);
                       for (yy = [1.45 : 0.62 : 6.3], zz = [FLOOR + 3.4 : 0.55 : FLOOR + 7.4]) fbox(P2 - 1.25, yy, zz, 1.2, 0.5, 0.45); }
        windsor(BAY[0], W - (ERA < 2000 ? 1.6 : 3.8), 180);                    // at the operator's table
        windsor(P1 + 4.0, W - IW - 3.8, -90);                                   // at the roll-top
        windsor(P2 - 3.7, 15.5, 90);                                            // at the counter
    }
    paint("iron") {
        potbelly(28.6, 7.5, top);                                               // stove, pipe straight up (photo)
        fbox(30.6, IW + 0.1, FLOOR, 2.2, 2.2, 3.4);                             // safe - ESTIMATE
        fbox(BAY[0] - 0.4, W - (ERA < 2000 ? 0.0 : IW + 1.8), FLOOR + 2.6, 0.8, 0.5, 0.5);   // telegraph sounder and relay
        fbox(P2 - 1.2, 15.3, FLOOR + 9.0, 0.5, 0.5, 0.9);                       // the lamp on the cupboard
    }
    // ---- men's waiting room (36.5 - 52) ----
    paint("wood") {
        bench_x(41.0, 51.6, IW, 1);  bench_x(41.0, 51.6, W - IW, -1);
        bench_double(40, 49, 12.5);
    }
    paint("iron") potbelly(45, 21.5, top);
    // ---- baggage room (52 - 62) ----
    trunk(52.6, IW + 0.2); trunk(52.6, IW + 2.2, 2.6, 1.7, 1.6); trunk(59.0, W - IW - 2.0, 2.6, 1.8, 2.3);
    paint("wood") { fbox(53.5, 11, FLOOR + 1.0, 4.5, 2.6, 0.25);                // four-wheel baggage truck
                    for (dx = [0.5, 3.5]) fbox(53.5 + dx, 11.2, FLOOR, 0.5, 2.2, 1.0); fbox(52.8, 12.0, FLOOR + 1.0, 0.8, 1.0, 0.15); }
    paint("wood") fbox(P4 - 1.6, 2, FLOOR, 1.4, 7, 5.5);                         // shelving
    // ---- freight room (62 - 103): open to the roof, platform scale by the town door ----
    paint("iron") { fbox(80.5, IW + 0.6, FLOOR - 0.04, 7, 5, 0.1);             // scale platform
                    fbox(88.0, IW + 0.4, FLOOR, 0.8, 1.2, 4.6); }               // beam and stand
    paint("wood") {
        fbox(63, W - IW - 2.6, FLOOR, 4.5, 2.4, 3.3);                           // freight clerk's desk - ESTIMATE
        if (SHOW_ROOF) for (x = [L - IW - 0.8 : -9.5 : P4 + 2]) fbox(x, IW, PLATE - 0.6, 0.5, W - 2 * IW, 0.5);   // ties
        if (SHOW_ROOF) fbox(P4, W / 2 - 0.25, PLATE - 0.6, L - IW - P4, 0.5, 0.5);
    }
    for (c = [[66, 2.0, 4, 3, 3], [66, 5.2, 3, 2.5, 2.2], [96, 2, 5, 4, 3.5], [96, 6.5, 3, 3, 2.5], [97, W - IW - 4.5, 4, 3.5, 3]])
        crate(c[0], c[1], c[2], c[3], c[4]);
    for (b = [[71, 2.2], [73, 2.2], [72, 4.1], [100, 21], [100, 23]]) barrel(b[0], b[1]);
    // drop lights
    for (pz = [[8, 8.5], [8, 21.5], [17, 8.5], [17, 21.5], [30.5, 11], [30.5, 23], [44, 8.5], [44, 21.5], [57, 15]]) lamp(pz[0], pz[1], top);
    for (x = [72, 88]) lamp(x, 15, PLATE - 0.4);
}

// ---- the depot ----
walls();
for (o = WINS) face(o[0], o[1]) seg_window(o[2], o[3], o[4]);
for (o = DOORS) face(o[0], o[1]) seg_door(o[2], o[3], o[4]);
if (SHOW_ROOF) for (dx = [-GDX, 0, GDX]) face(W / 2 + dx, 2) {
    paint("glass") translate([0, 0, ft(0.45)]) linear_extrude(ft(0.06)) rnd_shape(GW, GH);
    paint("brick") linear_extrude(ft(0.25)) difference() { offset(delta = ft(0.35)) rnd_shape(GW, GH); rnd_shape(GW, GH); }
}
if (SHOW_ROOF) paint("stone") face(W / 2, 2) translate([-ft(3.6), ft(GZ - 0.35), 0]) cube([ft(7.2), ft(0.35), ft(0.3)]);
if (!ADDN && SHOW_ROOF) face(W / 2, 3) { paint("glass") translate([0, 0, ft(0.45)]) linear_extrude(ft(0.06)) rnd_shape(2.4, GH);
                            paint("brick") linear_extrude(ft(0.25)) difference() { offset(delta = ft(0.35)) rnd_shape(2.4, GH); rnd_shape(2.4, GH); } }
if (ERA < 2000) op_bay();
if (SHOW_ROOF) gable_roof(0, L, 0, W, PLATE, RISE, OV, RAKE);
if (SHOW_ROOF) brackets();
boards(0);
if (SHOW_INTERIOR) interior();
if (SHOW_ROOF) for (c = CHIMS) paint("chimney") { fbox(c[0] - 1, c[1] - 1.3, PLATE, 2, 2.6, c[2] - PLATE); fbox(c[0] - 1.2, c[1] - 1.5, c[2] - 0.6, 2.4, 3, 0.6); }
if (ADDN) addition();
platform();
