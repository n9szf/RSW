// =====================================================================
//  MILWAUKEE ROAD (C.M.&St.P.) - TACOMA, WASH. PASSENGER DEPOT, 25th AND "A" STREET
//  Built by the Tacoma Eastern Railroad, bought by the Milwaukee Road 1910, its Tacoma
//  passenger station from 1909/1911 until the new Milwaukee Way station opened 20 Apr 1954.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, 1916 appearance. Stand-alone (no includes).
//
//  KNOWN (one photo: MPL MilwRoad 9482, ICC valuation Section 5A, 1916, "South Side View",
//  "C.M.&St.P.Ry. DEPOT 25th & A St. TACOMA WASH."; HistoryLink 10999; Wikipedia "Tacoma
//  station (Milwaukee Road)")
//   - Long one-and-a-half storey wood depot, ridge along the track, very large hipped roof
//     whose track-side slope runs down over a covered platform (veranda) on square posts.
//   - FIVE gabled dormers on the track-side slope, each with a pair of sash; the east one is
//     wider. One brick chimney near the east end, behind the ridge.
//   - Walls: wood shingles above a drop-siding wainscot, white trim, white casings,
//     tall 1-over-1 sash, several doors to the platform; steps up to the east door.
//   - Wide plank platform on the south (track) side; wooden pole line along the track.
//   - Site today (Google Earth, Sep 2025): S 25th / E 25th and A Street, next to the rail line
//     below the I-705 ramps; the depot is gone.
//  ESTIMATE (no plan found; MPL digital collection has only this one photo, Dec 2026)
//   - Size 90 x 30 ft, from window/door sizes in the photo (the west end is cut off the print;
//     taken as symmetric about the middle dormer). Could be 80-100 ft long.
//   - Wall plate / porch eave 10.5 ft, ridge 25 ft, veranda 8 ft deep, posts every 11 ft.
//   - Hip at the WEST end (out of the photo), the whole TOWN (north) side, both end walls,
//     town-side dormers (copied from the track side), every opening away from the track side,
//     floor height, name boards, chimney size, ALL colours (1916 photo is black and white).
//
//  INTERIOR (added 17 Dec 2026, nightly interior backfill - ALL ESTIMATE, no plan or interior photo found):
//   rooms from the east end: baggage and express 0-20 ft (east end door, track door at 14.5),
//   ticket office 20-34 ft (ticket window into the waiting room, desk, safe), general waiting room
//   34-62 ft (town double doors, track door, benches, stove), women's waiting room 62-76 ft,
//   men's smoking room 76-90 ft. Plank floor, plaster partitions with doorways.
//  x along the track, x = 0 EAST end (x grows to the west), y = 0 town (north) side,
//  track (south) side +y, feet. Seen from the track, west is on the left as in the 1916 photo.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid out for printing:
//    "wall_track", "wall_town", "end_west", "end_east", "base", "roof", "porch", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  PAINT: "" = everything; a paint name = only that paint (used by the Blender render script).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
PAINT   = "";
INTERIOR = true;    // (17 Dec 2026 interior backfill) floor, partitions and furniture in PART "all" - rooms ESTIMATE
DEPOT_ROOF = true;  // false leaves off the roof and dormers, to look in from above

// colours: ESTIMATE (1916 photo shows a mid-dark body with white trim and a dark roof)
COL = [["walls", "#7A6A50"], ["wainscot", "#6A5A42"], ["trim", "#ECE6D6"], ["roof", "#4E4A45"],
       ["glass", "#33464F"], ["doors", "#5A3E2A"], ["foundation", "#A7A398"], ["platform", "#8A7B66"],
       ["chimney", "#8E4A36"], ["sash", "#ECE6D6"], ["sign", "#ECE6D6"], ["letters", "#1E1E1E"], ["floor", "#8A6440"], ["plaster", "#D9D2BC"], ["furniture", "#5A3E2A"], ["iron", "#2E2E2E"]];
function col(n) = COL[search([n], COL)[0]][1];
module paint(n) if (PAINT == "" || PAINT == n) color(col(n)) children();
module FT() scale(304.8 / SCALE) children();

// ---- main sizes (feet) ----------------------------------------------------------------------
L = 90;  W = 30;  T = 0.5;          // length, width, wall thickness
FL = 1.5;                           // floor / top of foundation above grade
E = 10.5;                           // wall plate = porch eave
PD = 8;  OVT = 2;  OVE = 2;         // veranda depth (track side), town and end overhang
FAS = 0.5;  RISE = 14;              // fascia, roof rise above the fascia
YR = W / 2;                         // ridge line
RT = W + PD - YR;  RN = YR + OVT;  RE = RN;      // horizontal runs: track, town, ends
PLAT = 0.6;                         // platform top
C = L / 2;
G  = max(0.05, 0.22 * SCALE / 304.8);   // groove depth (ft)
GW = max(0.06, 0.30 * SCALE / 304.8);   // groove width
TR = max(0.08, 0.30 * SCALE / 304.8);   // trim stand-out
WAIN = 4.3;                         // top of wainscot = window sill
WH = 5.2;                           // window height
DH = 7.5;  DW = 3.5;                // doors

// openings [u along wall, width, bottom z, top z, kind 0 window 1 door]
WIN_TRACK = [for (x = [-38, -31.5, -25, -19.5, -14, -3, 3.5, 20, 26.5, 35, 41]) [C - x, 3.2, WAIN, WAIN + WH, 0]];
DOOR_TRACK = [for (x = [-9, 16.5, 30.5]) [C - x, DW, FL, FL + DH, 1]];
WIN_TOWN = [for (x = [-38, -30, -22, -12, 12, 22, 30, 38]) [C - x, 3.2, WAIN, WAIN + WH, 0]];
DOOR_TOWN = [[C - 2.5, 3.5, FL, FL + DH, 1], [C + 2.5, 3.5, FL, FL + DH, 1]];
END_W = [[8 - T, 3.2, WAIN, WAIN + WH, 0], [22 - T, 3.2, WAIN, WAIN + WH, 0]];
END_E = [[6 - T, 3.2, WAIN, WAIN + WH, 0], [W / 2 - T, 5, FL, FL + 8, 1], [24 - T, 3.2, WAIN, WAIN + WH, 0]];
DORM = [[C + 31, 7], [C + 11, 7], [C, 6], [C - 11, 7], [C - 30, 8.5]];   // [x, width]; the wide one is east
POSTS = [for (i = [0 : 8]) 1 + i * 11];
CHIM = [C - 32, YR - 2.5, 2.5, 2];  // x, y, size x, size y

// ---- walls: built flat, u along, v = height (z), w = thickness (w = T is the outside) ------
module wall_flat(len, ops, corners = true, sign = false) {
    difference() {
        paint("walls") translate([0, FL, 0]) cube([len, E - FL, T]);
        for (o = ops) translate([o[0] - o[1] / 2, o[2], -1]) cube([o[1], o[3] - o[2], T + 2]);
        for (v = [FL + 0.35 : 0.35 : WAIN - 0.2]) translate([-1, v, T - G]) cube([len + 2, GW, 1]);       // drop siding
        for (v = [WAIN + 0.5 : 0.45 : E - 0.4]) translate([-1, v, T - G]) cube([len + 2, GW, 1]);        // shingle courses
    }
    paint("trim") {
        translate([0, WAIN - 0.25, T]) difference() {                                                    // belt / sill course
            cube([len, 0.3, TR]);
            for (o = ops) if (o[4] == 1) translate([o[0] - o[1] / 2 - 0.3, -1, -1]) cube([o[1] + 0.6, 3, 3]);
        }
        translate([0, FL, T]) cube([len, 0.35, TR]);                                                         // water table
        for (o = ops) translate([o[0] - o[1] / 2, 0, T]) difference() {                                    // casings
            translate([-0.35, o[2] - (o[4] ? 0 : 0.2), 0]) cube([o[1] + 0.7, o[3] - o[2] + (o[4] ? 0.4 : 0.6), TR]);
            translate([0, o[2], -1]) cube([o[1], o[3] - o[2], 3]);
        }
        if (corners) for (u = [0, len - 0.45]) translate([u, FL, T]) cube([0.45, E - FL, TR]);
    }
    for (o = ops) translate([o[0] - o[1] / 2, o[2], 0]) {
        if (o[4] == 0) {                                                                                     // 1-over-1 sash
            paint("sash") difference() {
                cube([o[1], o[3] - o[2], T * 0.45]);
                translate([0.25, 0.25, -1]) cube([o[1] - 0.5, (o[3] - o[2]) / 2 - 0.35, 3]);
                translate([0.25, (o[3] - o[2]) / 2 + 0.1, -1]) cube([o[1] - 0.5, (o[3] - o[2]) / 2 - 0.35, 3]);
            }
            if (PART == "all") paint("glass") translate([0, 0, 0.05]) cube([o[1], o[3] - o[2], 0.05]);
        } else paint("doors") difference() {                                                                 // panel door with a glass upper half
            cube([o[1], o[3] - o[2], T * 0.5]);
            translate([0.35, (o[3] - o[2]) * 0.55, T * 0.3]) cube([o[1] - 0.7, (o[3] - o[2]) * 0.38, 1]);
            for (k = [0, 1]) translate([0.35 + k * (o[1] - 0.6) / 2, 0.5, T * 0.4]) cube([(o[1] - 1.0) / 2, (o[3] - o[2]) * 0.42, 1]);
        }
    }
    if (sign) {                                                                                              // name board under the eave
        sw = 12; sh = 1.5; sz = E - 2.1;
        translate([len / 2 - sw / 2, sz, T + TR]) {
            paint("sign") cube([sw, sh, 0.2]);
            paint("letters") translate([sw / 2, sh / 2, 0.15]) linear_extrude(0.15)
                text("TACOMA", size = 0.95, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        }
    }
}
// place a flat wall: x = ox + sx*u, y = oy + sy*w ... (long walls) or along y (ends)
module long_wall(side) {
    if (side == 1) multmatrix([[1, 0, 0, 0], [0, 0, 1, W - T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
    else multmatrix([[1, 0, 0, 0], [0, 0, -1, T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
}
module end_wall(side) {
    if (side == 1) multmatrix([[0, 0, 1, L - T], [1, 0, 0, T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
    else multmatrix([[0, 0, -1, T], [-1, 0, 0, W - T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();   // turned, not mirrored, so the name board reads
}
module w_track() wall_flat(L, concat(WIN_TRACK, DOOR_TRACK));
module w_town()  wall_flat(L, concat(WIN_TOWN, DOOR_TOWN));
module e_west()  wall_flat(W - 2 * T, END_W, false, true);
module e_east()  wall_flat(W - 2 * T, END_E, false, true);

// ---- roof: one hip over the house and the veranda ------------------------------------------
module roof_hull(dz = 0) hull() {
    translate([-OVE, -OVT, E + dz]) cube([L + 2 * OVE, W + PD + OVT, FAS]);
    translate([-OVE + RE, YR - 0.01, E + FAS + RISE - 0.02 + dz]) cube([L + 2 * OVE - 2 * RE, 0.02, 0.02]);
}
function zr(y) = y >= YR ? E + FAS + RISE * (W + PD - y) / RT : E + FAS + RISE * (y + OVT) / RN;
SKIN = max(0.45, 1.6 * SCALE / 304.8);
module roof_cavity() {             // hollow inside for the printed roof: 45 deg sides, capped by the skin
    m = T + 0.4; hw = W / 2 - m;
    intersection() {
        hull() {
            translate([m, m, E - 0.01]) cube([L - 2 * m, W - 2 * m, 0.01]);
            translate([m + hw, YR - 0.01, E + hw]) cube([L - 2 * m - 2 * hw, 0.02, 0.01]);
        }
        roof_hull(-SKIN * 1.35);
    }
}
module droof(x, dw, side, yb, yf, dy, ze, rise, dz) hull() {
    translate([x - dw / 2 - 0.4, side == 1 ? yb : yf - 0.4, ze + dz]) cube([dw + 0.8, dy + 0.4, 0.25]);
    translate([x - 0.01, side == 1 ? yb : yf - 0.4, ze + rise + dz]) cube([0.02, dy + 0.4, 0.25]);
}
module dormer(x, dw, side) {       // side 1 = track, 0 = town
    yf = side == 1 ? W + 2 : 1;
    zs = zr(yf) + 0.5;  wh = 3.0;  ze = zs + wh + 0.5;  rise = (dw / 2 + 0.4) * 10 / 12;
    yb = YR;  s = side == 1 ? 1 : -1;
    y0 = min(yb, yf);  dy = abs(yf - yb);
    difference() {
        union() {
            paint("walls") translate([x - dw / 2, y0, zs - 3]) cube([dw, dy, ze - zs + 3]);
            paint("roof") difference() {                                   // gable roof, 0.4 ft thick shell
                droof(x, dw, side, yb, yf, dy, ze, rise, 0);
                droof(x, dw, side, yb, yf, dy, ze, rise, -0.4);
            }
            paint("walls") hull() {                                        // gable infill
                translate([x - dw / 2, y0, ze - 0.01]) cube([dw, dy, 0.01]);
                translate([x - 0.01, y0, ze + rise * dw / (dw + 0.8) - 0.3]) cube([0.02, dy, 0.01]);
            }
            paint("trim") translate([x - dw / 2 - 0.4, side == 1 ? yf - 0.1 : yf - 0.3, ze - 0.05]) cube([dw + 0.8, 0.4, 0.3]);  // cornice return
            paint("trim") translate([x, side == 1 ? yf + TR : yf, 0]) rotate([90, 0, 0]) linear_extrude(TR)
                difference() {                                              // casing round the pair of sash
                    translate([-dw / 2 + 0.6, zs - 0.2]) square([dw - 1.2, wh + 0.4]);
                    translate([-dw / 2 + 0.9, zs]) square([dw - 1.8, wh]);
                }
        }
        translate([x - dw / 2 + 0.9, yf - s * 0.3 - (s == 1 ? 0 : 1), zs]) cube([dw - 1.8, 1, wh]);   // window recess
        if (PART != "all") roof_hull(-SKIN * 1.35);
    }
    paint("sash") translate([x, side == 1 ? yf - 0.3 : yf + 0.42, 0]) rotate([90, 0, 0]) linear_extrude(0.12)
        difference() {
            translate([-dw / 2 + 0.9, zs]) square([dw - 1.8, wh]);
            for (k = [0, 1]) translate([-dw / 2 + 1.1 + k * (dw - 1.8) / 2, zs + 0.2]) square([(dw - 1.8) / 2 - 0.4, wh - 0.4]);
        }
    if (PART == "all") paint("glass") translate([x - dw / 2 + 0.9, yf - s * 0.45 - 0.03, zs]) cube([dw - 1.8, 0.06, wh]);
}
module roof() {
    difference() {
        paint("roof") roof_hull();
        if (PART != "all") roof_cavity();
    }
    for (d = DORM) { dormer(d[0], d[1], 1); dormer(d[0], d[1], 0); }
    paint("chimney") translate([CHIM[0] - CHIM[2] / 2, CHIM[1] - CHIM[3] / 2, PART == "all" ? E : zr(CHIM[1]) - 3])
        difference() {
            union() {
                cube([CHIM[2], CHIM[3], E + FAS + RISE + 3 - (PART == "all" ? E : zr(CHIM[1]) - 3)]);
                translate([-0.2, -0.2, E + FAS + RISE + 2.4 - (PART == "all" ? E : zr(CHIM[1]) - 3)]) cube([CHIM[2] + 0.4, CHIM[3] + 0.4, 0.4]);
            }
            translate([0.4, 0.4, 3]) cube([CHIM[2] - 0.8, CHIM[3] - 0.8, 100]);
        }
}

// ---- veranda posts and beam, base, platform -------------------------------------------------
module porch_flat() paint("trim") {          // flat: x along, y = height, z = depth
    translate([-OVE, E - 0.7, 0]) cube([L + 2 * OVE, 0.7, 0.5]);
    for (x = POSTS) translate([x - 0.25, PLAT, 0]) cube([0.5, E - PLAT, 0.5]);
    for (x = POSTS) for (s = [-1, 1]) if (x + s * 1.6 > -OVE && x + s * 1.6 < L + OVE)      // knee braces
        hull() { translate([x + s * 0.25 - 0.15, E - 2.2, 0]) cube([0.3, 0.3, 0.5]); translate([x + s * 1.6 - 0.15, E - 0.75, 0]) cube([0.3, 0.05, 0.5]); }
}
module porch() multmatrix([[1, 0, 0, 0], [0, 0, 1, W + PD - 0.75], [0, 1, 0, 0], [0, 0, 0, 1]]) porch_flat();
module base() paint("foundation") difference() {
    cube([L, W, FL]);
    if (PART != "all") translate([1, 1, -1]) cube([L - 2, W - 2, FL + 1 - 0.35]);
}
PX0 = -20;  PX1 = L + 20;  PY = 16;
module platform() {
    paint("platform") difference() {
        translate([PX0, W, 0]) cube([PX1 - PX0, PY, PLAT]);
        for (x = [PX0 + 0.5 : 0.5 : PX1 - 0.3]) translate([x, W - 1, PLAT - G]) cube([GW, PY + 2, 1]);
    }
    paint("platform") for (d = DOOR_TRACK) translate([d[0] - 2.5, W, 0]) {      // two steps up to each door
        cube([5, 1.6, PLAT + (FL - PLAT) / 2]);
        cube([5, 0.8, FL]);
    }
}


// ---- interior (17 Dec 2026 backfill, rooms ESTIMATE) ---------------------------------------
PARTS_X = [20, 34, 62, 76];                  // partitions (x), doorway in each near the track side
module bench(x, y, l, along = true) paint("furniture") translate([x, y, FL]) {
    if (along) { cube([l, 1.5, 1.5]); translate([0, 1.3, 0]) cube([l, 0.2, 3]); }
    else { cube([1.5, l, 1.5]); translate([1.3, 0, 0]) cube([0.2, l, 3]); }
}
module stove(x, y) paint("iron") translate([x, y, FL]) { cylinder(r = 1.1, h = 3.6, $fn = 16); translate([0, 0, 3.6]) cylinder(r = 0.25, h = E - FL - 3.6, $fn = 8); }
module interior() {
    paint("floor") translate([T, T, FL]) cube([L - 2 * T, W - 2 * T, 0.1]);
    paint("plaster") for (x = PARTS_X) difference() {
        translate([x - 0.2, T, FL]) cube([0.4, W - 2 * T, E - FL]);
        translate([x - 1, W - T - 5.5, FL - 0.1]) cube([2, 3.5, 7.5]);           // doorway
        if (x == 34) translate([x - 1, 9, FL + 3.4]) cube([2, 3, 2.4]);         // ticket window
    }
    // baggage and express 0-20: trunks, a four-wheel cart, scale
    paint("furniture") { for (i = [0 : 3]) translate([3 + i * 3, 3, FL]) cube([2.4, 1.6, 1.6 + (i % 2) * 0.6]);
                         translate([6, 14, FL]) cube([7, 3, 2.2]); }
    paint("iron") translate([2, 22, FL]) cube([3, 3, 0.6]);
    // ticket office 20-34: counter at the window, desk, safe, chair
    paint("furniture") { translate([30.5, 5, FL]) cube([3, 10, 3.4]); translate([22, 2, FL]) cube([5, 2.5, 2.6]);
                         translate([23.5, 5, FL]) cube([1.5, 1.5, 1.6]); }
    paint("iron") translate([22, 22, FL]) cube([2.5, 2.5, 3.5]);
    // general waiting room 34-62: back-to-back benches, wall benches, stove
    for (x = [37, 53]) bench(x, 11, 8);
    for (x = [37, 53]) bench(x, 15, 8);
    bench(35, T, 6); bench(55, T, 6); stove(48, 22);
    // women's waiting 62-76 and men's smoking room 76-90: wall benches and a stove each
    bench(64, T, 10); bench(L - T - 1.5, 4, 14, false); bench(78, T, 10);
    stove(69, 18); stove(83, 18);
}

// ---- assembly and kit layout ---------------------------------------------------------------
module assembled() {
    base();
    long_wall(1) w_track();  long_wall(0) w_town();
    end_wall(0) e_east();    end_wall(1) e_west();
    if (DEPOT_ROOF) roof();  porch();  platform();
    if (INTERIOR) interior();
}
BEDFT = BED * SCALE / 304.8 * 0.98;
GAP = 10 * SCALE / 304.8;
module split(sx, sy, x0 = 0, y0 = 0) {
    nx = ceil(sx / BEDFT);  ny = ceil(sy / BEDFT);
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = 1 + i + j * nx;
        if (SECTION == 0 || SECTION == k) translate([i * GAP, j * GAP, 0]) intersection() {
            children();
            translate([x0 + i * sx / nx, y0 + j * sy / ny, -50]) cube([sx / nx, sy / ny, 200]);
        }
    }
}
FLATWALL = [0, -FL, 0];
module kit() {
    if (PART == "wall_track") split(L, E - FL) translate(FLATWALL) w_track();
    if (PART == "wall_town")  split(L, E - FL) translate(FLATWALL) w_town();
    if (PART == "end_west")   split(W - 2 * T, E - FL) translate(FLATWALL) e_west();
    if (PART == "end_east")   split(W - 2 * T, E - FL) translate(FLATWALL) e_east();
    if (PART == "base")       split(L, W) translate([0, W, FL]) rotate([180, 0, 0]) base();
    if (PART == "roof")       split(L + 2 * OVE, W + PD + OVT + 1, -OVE, -OVT - 1) translate([0, 0, -E]) roof();
    if (PART == "porch")      split(L + 2 * OVE, E, -OVE, 0) porch_flat();
    if (PART == "platform")   split(PX1 - PX0, PY, PX0, W) platform();
}
FT() if (PART == "all") assembled(); else kit();
