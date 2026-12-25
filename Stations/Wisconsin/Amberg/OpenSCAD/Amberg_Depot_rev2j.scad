// =====================================================================
//  MILWAUKEE ROAD - AMBERG, WI DEPOT (about 1884, Milwaukee & Northern)
//  Rib Side Works.  HAND-BUILT - listed in CUSTOM in _common/generator/make_depots.py,
//  so the generator never overwrites it.  Not cut into print sections.
//
//  Rev 2, 16 Dec 2026 - redone from the Amberg Historical Society photos and
//  Ken Jones's notes (curator, Amberg Museum):
//   - TWO rooms (Ken): freight room at the NORTH end, agent + waiting room at the
//     SOUTH end, with the ticket / agent counter and the telegraph counter in it.
//   - Vertical board-and-batten siding with a low rail (AHS photos 1 and 3).
//   - Plain gable ends: stick-style king-post truss in the peak, AMBERG board below (photo 1).
//   - One chimney (photo 1), steep gable roof, eave brackets.
//   - Raised freight dock across the north end, plank passenger platform on the track side.
//   - Train-order semaphore on a tall mast in front of the agent's bay.
//   - Telegraph insulator bar under the track-side eave.
//   - No door in the north wall (Ken: that door is not original).
//  Rev 2j, 21 Dec 2026 - Ken Jones's second letter (21 Dec), applied:
//   - A WALL cuts the south room in two: passenger area to the north, agent area to the south.
//     It runs east-west across the building, starting just SOUTH of the east (town-side) door,
//     with a door opening at its WEST (track-side) end.  The agent's counter is on its south side,
//     with a ticket window in the wall (Ken: "most likely").  Passenger bench along the NORTH wall
//     of the waiting room, facing the ticket window.
//   - The chimney is attached to this wall and comes out just EAST of the ridge; the stove stands
//     against it on the passenger side and its pipe goes straight into the brick.
//   - Outer walls are TWO-TONED, the darker at the TOP (Ken: "look closely at the photos").
//   - The agent's bay moves south (x 6) so it is in the agent area; the passenger doors and the
//     town-side window move north of the wall.
//   ASSUMPTION: Ken's "east" = the TOWN side (y = 0), because the old chimney sat on the town slope.
//   Set EAST_IS_TOWN = false below if the track is on the west and the town on the east... i.e. if
//   east is the track side.  ESTIMATE: wall position (x 12.4), window and opening sizes, the height
//   where the dark band starts (UPPER_Z), chimney spot.  Ken offered the original building's
//   measurements later (TDQ-897 / TDQ-918).
//  KNOWN: the items above.  ESTIMATE: length 48 ft and width 24 ft (scaled roughly off
//  photo 1; about half the building survives at the museum), plate 14 ft, roof pitch
//  about 0.9 in 1, the room split (24 + 24), every opening position and size, chimney
//  place, dock and mast sizes.  Colours: M&N two-tone gray (Ken Jones, 17 Dec); exact shades ESTIMATE.
//
//  x along the track: x = 0 SOUTH end, x = 48 NORTH end.  y = 0 town side, track +y.
//  SCALE 29 G, 48 O, 87 HO.  DEPOT_INTERIOR = true by default; DEPOT_ROOF = false to look in.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
FLOOR = 3;                 // floor at freight-dock height (photo 1) - ESTIMATE
WAIN = 2.2;                // belt rail at the window-sill line, as in the winter agent photo (was mid-window)
// Colours (rev 2g, 17 Dec 2026): Milwaukee & Northern two-tone gray - light gray body and
// battens, dark gray trim, sash, truss and barge boards. Ken Jones (Amberg Historical Society,
// 17 Dec): the depot was always left in the M&N gray after the Milwaukee Road took it over;
// the museum's Cedarville flag stop has the same colours. Shades are the builder's MR grays (ESTIMATE).
// (Rev 2 to 2f were orange #D8642F / maroon #741C1F by Tom's choice - dropped.)
EAST_IS_TOWN = true;       // Ken's east = town side (y = 0)? ASSUMPTION - flip here if the photos say otherwise
WALLX = 12.4;              // the passenger / agent wall (x of its south face) - ESTIMATE
UPPER_Z = 12.1;            // dark upper band on the outside walls starts here (above the window drip caps) - ESTIMATE
COL_BODY = "#BDBDB6";
COL_TRIM = "#55585A";
COL_GLASS = "#C9D8DE";       // clear window glass, faint tint (rev 2h): see-through in the GLB (alpha) and renders (transmission)

L = 48;  W = 24;  PLATE = 15;  RISE = 0.9;  OV = 3;
// The builder drops the eave OV*RISE below the plate, so on this steep roof the soffit sits at
// PLATE - OV*RISE - 0.6 = 11.7 ft (rev 2e: 3 ft overhang so the deeper bay with side windows fits under it): every opening and the bay must stop under it (rev 2b, 16 Dec).
SPLIT = 24;                // partition between the agent / waiting room and the freight room
BLK = [0, L, 0, W, PLATE, RISE, 1, OV, 0];

WINS  = [[4, 0, 3, 5.5, FLOOR + 2.5], [20.5, 0, 3, 5.5, FLOOR + 2.5], [20.5, 1, 3, 5.5, FLOOR + 2.5],
         [7, 2, 3, 5.5, FLOOR + 2.5], [17, 2, 3, 5.5, FLOOR + 2.5]];   // rev 2j: track-side x4 gone (bay now there), town and track windows north of the wall
DOORS = [[15.5, 1, 3.5, 7, 0], [15.5, 0, 3.5, 7, 0],        // passenger doors, track and town side - just NORTH of the wall (rev 2j)
         [36, 1, 8, 8, 2], [36, 0, 8, 8, 2]];             // freight sliders
BAYX = 6;  BAYW = 9.5;  BAYD = 2.8;                      // bay stays inside the 3 ft overhang; deep enough for side windows
SOFFIT = PLATE - OV * RISE - 0.6;                          // underside of the boxed eave
function ey(e) = EAST_IS_TOWN ? WALL + e : W - WALL - e;     // y of a point e ft in from the east wall face
// ebox: box measured from the east wall inward: e0 = start, ew = width (rev 2j)
module ebox(x, e0, z, l, ew, h) fbox(x, EAST_IS_TOWN ? WALL + e0 : W - WALL - e0 - ew, z, l, ew, h);
CEY = 10.6;                                                // chimney centre, ft in from the east wall: just east of the ridge (Ken)
CHIM  = [[WALLX + 0.2, ey(CEY), PLATE + RISE * W / 2 + 2.5]];   // one chimney, ON the wall (rev 2j, Ken)

difference() {                                             // rev 2h: wall opened into the agent's bay
depot(blocks = [BLK], wins = WINS, doors = DOORS, bays = [], chims = [],     // chimney drawn below (hung, rev 2f)
      plat = [-24, L + 40, 14, 0.4],                       // plank platform, runs well north (photo 1)
      rooms = [[0, SPLIT, 6], [SPLIT, L - SPLIT, 3]]);
    if (DEPOT_INTERIOR) fbox(BAYX - BAYW / 2 + 0.6, W - 1.2, FLOOR, BAYW - 1.2, 1.5, SOFFIT - 0.8 - FLOOR);
}     // room 0 fitted below (agent + waiting in one room)


// ---- board and batten -------------------------------------------------------------------
// battens 1 ft apart over the whole wall, broken only where an opening is: they run on
// below each sill and above each window head and door head (rev 2c, Tom 16 Dec 2026)
//  opening = [centre, width, bottom z, top z] (outside the trim)
function wops(s) = concat(
    [for (o = WINS)  if (o[1] == s) [o[0], o[2] + 1.0, o[4] - 0.55, o[4] + o[3] + 1.0]],
    [for (o = DOORS) if (o[1] == s) [o[0], o[2] + 1.0, 0, FLOOR + o[3] + (o[4] == 2 ? 0.9 : 2.3)]],
    s == 1 ? [[BAYX, BAYW, 0, PLATE + 1]] : []);
function hit(x, ops) = [for (o = ops) if (abs(x - o[0]) < o[1] / 2 + 0.1) o];
module battens() paint("walls") {
    for (s = [0, 1]) { ops = wops(s);
        for (x = [0.6 : 1 : L - 0.6]) { h = hit(x, ops);
            segs = len(h) == 0 ? [[0.9, PLATE]] : [[0.9, h[0][2]], [h[0][3], PLATE]];
            for (g = segs) if (g[1] - g[0] > 0.25) fbox(x - 0.08, s ? W : -0.1, g[0], 0.16, 0.1, g[1] - g[0]); } }
    for (e = [0, 1]) { ops = wops(2 + e);
        for (y = [0.6 : 1 : W - 0.6]) { h = hit(y, ops);
            top = DEPOT_ROOF ? PLATE + RISE * (W / 2 - abs(y - W / 2)) - 0.2 : PLATE;
            segs = len(h) == 0 ? [[0.9, top]] : [[0.9, h[0][2]], [h[0][3], top]];
            for (g = segs) if (g[1] - g[0] > 0.25) fbox(e ? L : -0.1, y - 0.08, g[0], 0.1, 0.16, g[1] - g[0]); } }
}
battens();

// ---- casings: flat trim boards round every window and door (rev 2d, Tom 16 Dec; winter agent photo) ----
CW = 0.5;  CT = 0.18;                    // casing width and thickness (ft) - ESTIMATE
module window_casing(w, h, sill) paint("trim") {
    translate([ft(-w / 2 - CW), ft(sill - 0.3), 0]) cube([ft(CW), ft(h + 0.6), ft(CT)]);          // sides
    translate([ft(w / 2), ft(sill - 0.3), 0]) cube([ft(CW), ft(h + 0.6), ft(CT)]);
    translate([ft(-w / 2 - CW), ft(sill + h + 0.3), 0]) cube([ft(w + 2 * CW), ft(0.6), ft(CT)]);   // head board
    translate([ft(-w / 2 - CW - 0.15), ft(sill + h + 0.9), 0]) cube([ft(w + 2 * CW + 0.3), ft(0.1), ft(CT + 0.15)]);   // drip cap
    translate([ft(-w / 2 - CW - 0.2), ft(sill - 0.55), 0]) cube([ft(w + 2 * CW + 0.4), ft(0.25), ft(CT + 0.25)]);       // sill
}
module door_casing(w, h, type) paint("trim") {
    top = FLOOR + h + (type == 2 ? 0 : 1.4);                 // over the transom on passenger doors
    translate([ft(-w / 2 - CW), ft(FLOOR), 0]) cube([ft(CW), ft(top - FLOOR), ft(CT)]);
    translate([ft(w / 2), ft(FLOOR), 0]) cube([ft(CW), ft(top - FLOOR), ft(CT)]);
    translate([ft(-w / 2 - CW), ft(top), 0]) cube([ft(w + 2 * CW), ft(0.6), ft(CT)]);
    translate([ft(-w / 2 - CW - 0.15), ft(top + 0.6), 0]) cube([ft(w + 2 * CW + 0.3), ft(0.1), ft(CT + 0.15)]);
}
for (o = WINS)  on_face(BLK, o[0], o[1]) window_casing(o[2], o[3], o[4]);
for (o = DOORS) on_face(BLK, o[0], o[1]) door_casing(o[2], o[3], o[4]);

// ---- agent's bay (rev 2d): walls to the soffit, battens, corner boards, two tall windows in front ----
BF = BAYW - 2 * BAYD * 0.7;              // width of the bay front
BP = [[BAYX + BAYW / 2, W], [BAYX + BF / 2, W + BAYD], [BAYX - BF / 2, W + BAYD], [BAYX - BAYW / 2, W]];   // right to left: outward is +y
BWIN = [[-0.75 - 0.55, 1.5], [0.75 + 0.55, 1.5]];       // [centre on the front from its middle, width] - the pair
BSW = 1.4;                                               // side window width - ESTIMATE
BSILL = FLOOR + 2.5;  BWH = SOFFIT - 1.0 - BSILL;        // tall sash up to the head board under the soffit
// place a child drawn in the face plane (x along the face from p0, y up, z out)
module on_seg(p0, p1, along) translate([ft(p0[0]), ft(p0[1]), 0]) rotate([0, 0, atan2(p1[1] - p0[1], p1[0] - p0[0])])
    translate([ft(along), 0, 0]) rotate([90, 0, 0]) children();
BPI = [[BAYX + BAYW / 2 - 0.6, W - 0.2], [BAYX + BF / 2 - 0.35, W + BAYD - 0.5],
       [BAYX - BF / 2 + 0.35, W + BAYD - 0.5], [BAYX - BAYW / 2 + 0.6, W - 0.2]];   // inside face of the bay walls
wall_paint(0) difference() {
    translate([0, 0, ft(0.5)]) linear_extrude(ft(SOFFIT - 0.5)) polygon([for (q = BP) [ft(q[0]), ft(q[1])]]);
    if (DEPOT_INTERIOR) {                                    // hollow it and cut the window openings (rev 2h)
        translate([0, 0, ft(FLOOR)]) linear_extrude(ft(SOFFIT - 0.6 - FLOOR)) polygon([for (q = BPI) [ft(q[0]), ft(q[1])]]);
        for (b = BWIN) on_seg(BP[1], BP[2], BF / 2 - b[0]) translate([ft(-b[1] / 2), ft(BSILL), ft(-1.5)]) cube([ft(b[1]), ft(BWH), ft(3)]);
        for (k = [0, 2]) on_seg(BP[k], BP[k + 1], norm(BP[k + 1] - BP[k]) / 2)
            translate([ft(-BSW / 2), ft(BSILL), ft(-1.5)]) cube([ft(BSW), ft(BWH), ft(3)]);
    }
}
if (DEPOT_INTERIOR) paint("doors") translate([0, 0, ft(FLOOR - 0.05)]) linear_extrude(ft(0.06)) polygon([for (q = BPI) [ft(q[0]), ft(q[1])]]);   // bay floor
paint("foundation") translate([0, 0, 0]) linear_extrude(ft(0.5)) polygon([for (q = BP) [ft(q[0]), ft(q[1])]]);
for (k = [0 : 2]) let (p0 = BP[k], p1 = BP[k + 1], len = norm(p1 - p0)) {
    // battens, skipping the windows on the front (k = 1)
    for (u = [0.45 : 0.9 : len - 0.3]) {
        c = u - len / 2;                                  // from the face middle
        inwin = (k == 1 && len([for (b = BWIN) if (abs(c - b[0]) < b[1] / 2 + CW + 0.1) 1]) > 0)
             || (k != 1 && abs(c) < BSW / 2 + CW + 0.1);
        on_seg(p0, p1, u) paint("walls") for (g = inwin ? [[0.9, BSILL - 0.55]] : [[0.9, SOFFIT]])
            translate([-ft(0.08), ft(g[0]), 0]) cube([ft(0.16), ft(g[1] - g[0]), ft(0.1)]);
    }
    // corner boards at both ends of each face, belt course and water table round the bay
    on_seg(p0, p1, 0) paint("trim") {
        cube([ft(0.4), ft(SOFFIT), ft(0.14)]);
        translate([ft(len - 0.4), 0, 0]) cube([ft(0.4), ft(SOFFIT), ft(0.14)]);
        translate([0, ft(0.5), 0]) cube([ft(len), ft(0.4), ft(0.16)]);
    }
}
// the two tall windows on the bay front, and one in each angled side (so the agent sees up and down the line)
for (b = BWIN) on_seg(BP[1], BP[2], BF / 2 - b[0]) { window(b[1], BWH, BSILL); window_casing(b[1], BWH, BSILL); }
for (k = [0, 2]) on_seg(BP[k], BP[k + 1], norm(BP[k + 1] - BP[k]) / 2) { window(BSW, BWH, BSILL); window_casing(BSW, BWH, BSILL); }

// ---- gable ends: king-post truss and the AMBERG board --------------------------------------
RH = RISE * W / 2;                       // ridge height above the plate
module gable_truss(xf, s) paint("trim") {    // xf = outer face, s = +1 / -1 outward
    tie = PLATE + 0.45 * RH;
    hw = (RH - (tie - PLATE)) / RISE;    // half width of the gable at the tie beam
    t = 0.3;  dx = s > 0 ? xf : xf - t;
    fbox(dx, W / 2 - hw, tie - 0.25, t, 2 * hw, 0.5);                   // tie beam
    fbox(dx, W / 2 - 0.25, tie - 1.2, t, 0.5, PLATE + RH - tie + 1.2);  // king post with a drop below
    for (k = [-1, 1]) hull() {                                          // braces up to the rafters
        fbox(dx, W / 2 + k * 0.5 - 0.2, tie, t, 0.4, 0.4);
        fbox(dx, W / 2 + k * 3.6 - 0.2, PLATE + RISE * (W / 2 - 3.6) - 0.6, t, 0.4, 0.4); }
    for (k = [0, 1]) hull() {                                           // barge boards
        fbox(dx, k ? W + OV - 0.1 : -OV, PLATE - OV * RISE, t, 0.4, 0.6);
        fbox(dx, W / 2 - 0.2, PLATE + RH, t, 0.4, 0.6); }
}
module sign(xf, s) {
    z = PLATE + 1.0;  t = 0.15;  dx = s > 0 ? xf : xf - t;
    paint("stucco") fbox(dx, W / 2 - 4, z, t, 8, 1.3);
    paint("trim") translate([ft(s > 0 ? xf + t : xf - t), ft(W / 2), ft(z + 0.65)])
        rotate([90, 0, s > 0 ? 90 : -90]) linear_extrude(ft(0.06))
            text("AMBERG", size = ft(0.75), font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
if (DEPOT_ROOF) { gable_truss(L + 0.05, 1); gable_truss(-0.05, -1); }
sign(L + 0.05, 1); sign(-0.05, -1);

// ---- freight dock across the north end (photo 1) ------------------------------------------
paint("platform") {
    fbox(L, -8, 0, 10, W + 8, FLOOR - 0.1);                // deck at floor height
    for (y = [-7.5 : 4 : W - 1]) fbox(L + 9.6, y, 0, 0.4, 0.4, FLOOR - 0.1);
}

// ---- train-order semaphore at the agent's bay ---------------------------------------------
MASTY = W + 11;  MASTH = 38;          // at the track edge of the platform, about twice the ridge (photo 1)
paint("stucco") fbox(BAYX - 0.4, MASTY - 0.4, 0, 0.8, 0.8, MASTH);
paint("trim") {
    for (k = [-1, 1]) translate([ft(BAYX + k * 0.5), ft(MASTY), ft(MASTH - 2)])   // two blades, one each way
        rotate([0, k > 0 ? -5 : 185, 0]) cube([ft(5), ft(0.08), ft(0.7)]);
    fbox(BAYX - 0.5, MASTY - 0.6, MASTH - 3, 1, 1.2, 1.4);                       // lamp case
    for (z = [3 : 1.5 : MASTH - 4]) fbox(BAYX - 0.6, MASTY + 0.4, z, 1.2, 0.1, 0.12);   // ladder rungs
}

// ---- telegraph insulator bar under the track-side eave (photo 1) --------------------------
paint("trim") {
    fbox(L - 9, W + 0.1, SOFFIT - 0.9, 7, 0.3, 0.3);
    for (x = [L - 8.5 : 0.8 : L - 2.5]) fbox(x, W + 0.15, SOFFIT - 0.65, 0.25, 0.25, 0.4);
}

// ---- hung chimney (rev 2f, Tom 16 Dec): brick starts on a wooden shelf hung under the roof,
// not on the floor; the stovepipe rises from the stove and turns into its side through a thimble.
CX = CHIM[0][0];  CY = CHIM[0][1];  CTOP = CHIM[0][2];
CBOT = PLATE - 2.5;                                  // underside of the brick, about 12.5 ft - ESTIMATE
PIPEZ = CBOT + 1.1;                                  // height of the pipe's run into the thimble
SX = WALLX + 2.6;  SY = CY;                          // stove-top collar (stove against the wall, passenger side, rev 2j)
paint("chimney") {
    fbox(CX - 0.8, CY - 0.8, CBOT, 1.6, 1.6, (DEPOT_ROOF ? CTOP : PLATE + 0.5) - CBOT);
    if (DEPOT_ROOF) fbox(CX - 1, CY - 1, CTOP - 0.5, 2, 2, 0.5);                 // cap course
}
paint("doors") {                                     // shelf and the two hanger boards up to the roof
    fbox(CX - 1.2, CY - 1.2, CBOT - 0.4, 2.4, 2.4, 0.4);
    if (DEPOT_ROOF) for (k = [-1, 1]) fbox(CX + k * 1.05 - 0.15, CY - 0.1, CBOT - 0.4, 0.3, 0.2,
                                          PLATE + RISE * (W / 2 - abs(CY - W / 2)) - (CBOT - 0.4));
}
paint("roof") {                                      // stovepipe, 7 in round, black
    translate([ft(SX), ft(SY), ft(FLOOR + 3.2)]) cylinder(r = ft(0.29), h = ft(PIPEZ - FLOOR - 3.2 + 0.29), $fn = 20);
    translate([ft(SX), ft(SY), ft(PIPEZ)]) sphere(r = ft(0.29), $fn = 20);                        // elbow
    translate([ft(SX), ft(SY), ft(PIPEZ)]) rotate([0, -90, 0]) cylinder(r = ft(0.29), h = ft(SX - CX - 0.8 + 0.05), $fn = 20);   // pipe runs south into the chimney
    translate([ft(CX + 0.9), ft(SY), ft(PIPEZ)]) rotate([0, -90, 0]) cylinder(r = ft(0.42), h = ft(0.1), $fn = 24);   // thimble collar
    translate([ft(SX), ft(SY), ft(FLOOR + 3.2)]) cylinder(r = ft(0.36), h = ft(0.3), $fn = 20);   // collar on the stove
}

// ---- agent + waiting room: one room cut in two by the wall (rev 2j, Ken 21 Dec) ----------------
if (DEPOT_INTERIOR) {
    yi = WALL;  wi = W - 2 * WALL;  hi = PLATE - FLOOR - 0.4;
    WT = 0.4;  OPEN = 3;                                   // wall thickness; door opening at the WEST (track) end
    TWE0 = 4.5;  TWE1 = 8.5;                               // ticket window, ft in from the east wall - ESTIMATE
    paint("stucco") {                                      // the wall: east wall -> west end, opening at the west end
        ebox(WALLX, 0, FLOOR, WT, TWE0, hi);
        ebox(WALLX, TWE1, FLOOR, WT, wi - OPEN - TWE1, hi);
        ebox(WALLX, TWE0, FLOOR, WT, TWE1 - TWE0, 3.4);                // below the ticket window
        ebox(WALLX, TWE0, FLOOR + 6.6, WT, TWE1 - TWE0, hi - 6.6);     // above it
        ebox(WALLX, wi - OPEN, FLOOR + 7.2, WT, OPEN, hi - 7.2);       // over the doorway
    }
    paint("doors") {
        ebox(WALLX - 1.2, TWE0 - 0.4, FLOOR, 1.2, TWE1 - TWE0 + 0.8, 3.4);    // agent's counter, SOUTH side of the wall
        ebox(WALLX + WT, TWE0 - 0.3, FLOOR + 3.4, 0.9, TWE1 - TWE0 + 0.6, 0.15); // ticket-window shelf, passenger side
        fbox(BAYX - 2.5, W - 1.5, FLOOR, 5, 2.4, 2.6);     // telegraph table in the bay
        fbox(BAYX - 1, W - 4, FLOOR, 1.5, 1.5, 1.6);       // chair
        fbox(WALL + 0.1, yi + 0.2, FLOOR, 1.2, 2.5, 6.5);  // ticket case / pigeonholes on the south wall
        // passenger bench along the NORTH wall (the freight-room partition), facing the ticket window; gap for the doorway
        bx = SPLIT - 0.2 - 1.5;
        for (r = [[0.8, wi / 2 - 2.5], [wi / 2 + 2.5, wi - 0.8]]) {
            fbox(bx, yi + r[0], FLOOR, 1.5, r[1] - r[0], 1.4);
            fbox(SPLIT - 0.2 - 0.2, yi + r[0], FLOOR, 0.2, r[1] - r[0], 3);
        }
    }
    paint("roof") fbox(SX - 1, SY - 1, FLOOR, 2, 2, 3.2);  // stove (black iron), against the wall, passenger side
    paint("trim") fbox(WALL + 0.1, yi + 3.6, FLOOR, 2.2, 2.2, 3.2);   // safe, agent area
}

// ---- two-tone outside (rev 2j, Ken 21 Dec): the walls are darker at the TOP ------------------
paint("trim") {
    fbox(-0.14, -0.14, UPPER_Z, L + 0.28, 0.14, PLATE - UPPER_Z);        // town side
    fbox(-0.14, W, UPPER_Z, L + 0.28, 0.14, PLATE - UPPER_Z);            // track side
    fbox(-0.14, 0, UPPER_Z, 0.14, W, PLATE - UPPER_Z);                   // south end
    fbox(L, 0, UPPER_Z, 0.14, W, PLATE - UPPER_Z);                       // north end
}
