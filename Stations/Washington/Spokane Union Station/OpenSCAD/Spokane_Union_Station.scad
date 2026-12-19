// =====================================================================
//  SPOKANE UNION STATION, Trent Avenue (now Spokane Falls Blvd) between Howard and Washington Sts,
//  Spokane WA. Built 1913-14 by Robert E. Strahorn's North Coast / Oregon-Washington Railroad &
//  Navigation Co. (Union Pacific). Opened 14-16 Sept 1914 with the Milwaukee Road (C.M.&St.P.) as
//  joint tenant; the Spokane International (S.I.Ry) also used it. Elevated tracks behind it on the
//  Union-Milwaukee trestle. Torn down 1972-73 for Expo '74; site = Riverfront Park (Red Wagon area).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, appearance ca. 1930-1972 (marquee, signs).
//  Stand-alone (no includes).
//
//  KNOWN (photos, see ../Reference)
//   - Four storeys (Spokane Historical): stone ground storey on Trent, red brick above, white stone /
//     terra cotta trim on the town side. Steel frame cased in concrete (Spokesman-Review 2018).
//   - Trent front: a pavilion at each end with one tall window on the 2nd-3rd floors, 7 arched bays
//     between, tall round-arched windows over two storeys between stone pilasters, flat marquee on
//     rods over the ground storey (1930s on), stone band, a row of pairs of windows, heavy modillion
//     cornice, an attic storey with pairs of windows and a top cornice; hip roof (green in the 1915
//     tinted postcard); a big square chimney at the north-west.
//   - Tracks on an elevated deck behind (north), at the 2nd floor: the waiting room is on the
//     second floor at track level, up a large staircase from the street lobby (Spokane Historical).
//     House platform with a shed canopy on Y posts along the north wall (PNRA JMF13-05840.5), island
//     platforms with T-post umbrella sheds (Spokane Historical 5337).
//   - Two-storey annexes at both ends, up to the track deck: west one carries the open platform
//     canopy (postcard), east one = Railway Express Agency, with the big "UNION STATION / THE
//     MILWAUKEE ROAD / UNION PACIFIC / S.I.RY" sign (RRPictureArchives / Forster, 1930s).
//   - Waiting room (Spokane Historical 5339): arched windows on the Trent side, flat ceiling on deep
//     cross beams, pilasters, dark wainscot, an arched panel in the end wall, stair well with a
//     balustrade, brass chandeliers, long wooden benches. Marble floors (Quinn).
//  ESTIMATE (no drawings found: MPL has only the freight-house layout D2599 that ends at the station)
//   - ALL SIZES. Length 190 ft / depth 78 ft from the bay count (7 arched bays of ~18.6 ft + two
//     30 ft pavilions) and photo proportions. Track deck 20 ft above Trent. Every height, window,
//     the north wall openings, the annex sizes (34 ft long), the roof pitch (5/12), the chimney,
//     the inside plan (waiting room 46 ft deep over the 7 arched bays, concourse behind it, lobby and
//     stair below), all colours.
//
//  MODE: "full" = 190 x 78 ft main block (HO 666 x 273 mm) + two 34 ft annexes.
//        "compressed" = 130 x 60 ft (4 arched bays, 24 ft pavilions, 24 ft annexes), same heights. (default)
//  x = 0 WEST face of the main block, x grows east along Trent; y = 0 the Trent (SOUTH) face,
//  y grows north to the tracks; z = 0 Trent sidewalk; feet.  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured), "flat" (Trent front relief for a backdrop), or a kit part:
//    walls (outside face up, each split at the 48 ft band into _lo and _up):
//    "south_lo", "south_up", "north_lo", "north_up", "end_lo" (print 2), "end_up" (print 2),
//    "roof", "chimney", "marquee", "annex_front" (2), "annex_end" (2), "annex_back" (2),
//    "annex_deck" (2), "canopy_annex" (2), "canopy_main", "canopy_post" (print one per post), "platform", "sign", "island_shed" (60 ft),
//    "base". Interior: "floor2" (track-level floor with stair well), "wr_wall" (waiting-room
//    north wall), "wr_end" (print 2), "wr_ceiling", "stair", "bench" (print NBENCH), "counter".
//  INTERIOR: waiting room, stair and lobby counter.  CUT: 0 whole; 1 = roof, everything above the
//    48 ft band and the waiting-room ceiling lifted off (cutaway).
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  PAINT: "" = everything; a paint name = only that paint (used by the Blender render script).
// =====================================================================
SCALE   = 87;
MODE    = "compressed";
PART    = "all";
SECTION = 0;
BED     = 240;
PAINT   = "";
INTERIOR = true;
CUT      = 0;

COL = [["brick", "#8A3B2B"], ["stone", "#D8CFBA"], ["roof", "#4E5E4C"], ["glass", "#BFD6E0"],
       ["sash", "#3A3328"], ["doors", "#3A2A1E"], ["marquee", "#2E3A33"], ["base", "#8E8A80"],
       ["walk", "#A9A59B"], ["deck", "#77736B"], ["canopy", "#4A4640"], ["post", "#3C3A36"],
       ["sign", "#EDE7D6"], ["letters", "#7A1E1A"], ["flat", "#5A5650"], ["plaster", "#C9C3A8"],
       ["wainscot", "#4A3828"], ["floor", "#D8D2C4"], ["floorband", "#5A5248"], ["oak", "#9A6A34"],
       ["brass", "#B39250"]];
function col(n) = COL[search([n], COL)[0]][1];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) if (PAINT == "" || PAINT == n) color(col(n), n == "glass" ? GLASS_ALPHA : 1) children();
module FT() scale(304.8 / SCALE) children();

// ---- main sizes (feet) ------------------------------------------------------------------------
C   = MODE == "full";
PW  = C ? 30 : 24;           // end pavilion width
NA  = C ? 7 : 4;             // arched bays
AB  = C ? 130 / 7 : 20.5;    // arched bay width
L   = 2 * PW + NA * AB;      // 190 / 130
D   = C ? 78 : 60;           // depth (Trent to the track side)
PJ  = 1.5;                   // pavilion projection
T   = 1.0;                   // wall thickness
AL  = C ? 34 : 24;           // annex length
AY  = 4;                     // annex front set back from the main front
PD  = 16;                    // house platform depth (north of the building)
// heights
TL  = 20;                    // track deck / 2nd floor level
ZS  = 48;                    // band at the 4th floor: walls split here, cutaway line
HC  = 58;                    // main cornice bottom
HT  = 70;                    // attic wall top (top cornice 70-72.5)
RR  = D / 2 * 5 / 12;        // hip roof rise (5/12)
HA  = TL;                    // annex wall top = deck
SK  = max(0.4, 1.5 * SCALE / 304.8);
DET = SCALE > 60;
WRD = C ? 46 : 38;           // waiting-room depth (from the inside of the Trent wall)
WRC = 46;                    // waiting-room ceiling (underside of the beams 43)

// ---- openings: [u centre, width, v bottom, v top (arch spring line), kind]
//      kind 0 window, 1 door, 2 arched window, 6 arched door
module opening_shape(o, grow = 0) {
    if (o[4] == 0 || o[4] == 1) translate([o[0] - o[1] / 2 - grow, o[2] - grow]) square([o[1] + 2 * grow, o[3] - o[2] + 2 * grow]);
    if (o[4] == 2 || o[4] == 6) {
        translate([o[0] - o[1] / 2 - grow, o[2] - grow]) square([o[1] + 2 * grow, o[3] - o[2] + grow]);
        translate([o[0], o[3]]) intersection() { circle(r = o[1] / 2 + grow, $fn = 40); translate([-o[1], 0]) square([2 * o[1], o[1]]); }
    }
}
module opening_fill(o, w0 = 0) {     // w0 = depth of the outside face (wall + block) at the opening
    gw = T * 0.35;
    top = o[4] == 2 || o[4] == 6 ? o[3] + o[1] / 2 : o[3];
    if (o[4] == 1 || o[4] == 6) {
        paint("doors") translate([o[0] - o[1] / 2, o[2], 0]) difference() {
            cube([o[1], min(o[3], o[2] + 8.5) - o[2], gw + 0.15]);
            for (k = [0 : 1]) translate([0.5 + k * o[1] / 2, 3.6, gw]) cube([o[1] / 2 - 0.8, 4.2, 1]);
        }
        if (o[3] > o[2] + 9) {           // transom
            if (PART == "all") paint("glass") translate([o[0] - o[1] / 2, o[2] + 8.5, gw - 0.1]) cube([o[1], o[3] - o[2] - 8.5, 0.06]);
            paint("sash") translate([o[0] - o[1] / 2, o[2] + 8.5, gw - 0.1]) cube([o[1], 0.4, 0.25]);
        }
    } else {
        if (PART == "all") paint("glass") translate([0, 0, gw - 0.1]) linear_extrude(0.06) opening_shape(o);
        paint("sash") translate([0, 0, gw - 0.1]) linear_extrude(0.25) intersection() {
            opening_shape(o);
            union() {
                difference() { opening_shape(o); opening_shape(o, -0.3); }
                if (o[4] == 2) {             // big arched window: 3 lights, transom bar at the spring line
                    for (s = [-1, 1]) translate([o[0] + s * o[1] / 6 - 0.15, o[2]]) square([0.3, top - o[2]]);
                    translate([o[0] - o[1], o[3] - 0.15]) square([2 * o[1], 0.3]);
                    translate([o[0] - o[1], (o[2] + o[3]) / 2 - 0.15]) square([2 * o[1], 0.3]);
                } else {
                    translate([o[0] - 0.15, o[2]]) square([0.3, top - o[2]]);
                    if (o[3] - o[2] > 14) for (f = [1 / 3, 2 / 3]) translate([o[0] - o[1], o[2] + (o[3] - o[2]) * f - 0.15]) square([2 * o[1], 0.3]);
                    else translate([o[0] - o[1], (o[2] + o[3]) / 2 - 0.15]) square([2 * o[1], 0.3]);
                }
            }
        }
    }
}
module opening_trim(o, po) {
    zf = T + po;
    if (o[4] == 0) paint("stone") {
        translate([o[0] - o[1] / 2 - 0.5, o[2] - 0.6, zf - 0.01]) cube([o[1] + 1.0, 0.6, 0.45]);
        translate([o[0] - o[1] / 2 - 0.4, o[3], zf - 0.01]) cube([o[1] + 0.8, 0.9, 0.3]);
        if (o[1] > 7) for (s = [-1, 1]) translate([o[0] + s * (o[1] / 2 + 0.4) - 0.4, o[2], zf - 0.01]) cube([0.8, o[3] - o[2], 0.3]);
    }
    if (o[4] == 2 || o[4] == 6) {
        paint("stone") translate([0, 0, zf - 0.01]) linear_extrude(0.3) difference() {
            opening_shape(o, 1.0); opening_shape(o);
            translate([o[0] - o[1], o[3] - 2 * o[1]]) square([2 * o[1], 2 * o[1] - 0.01]);
        }
        paint("stone") translate([o[0] - 0.6, o[3] + o[1] / 2 - 0.2, zf - 0.01]) cube([1.2, 1.6, 0.5]);
    }
}
// bands: [v0, v1, out, modillions 0/1]; blocks: [u0, u1, v0, v1, out, paint, rustication 0/1]
module wall(len, h, ops, bands, blocks, gab = 0) {
    function po(o) = max([0, for (b = blocks) if (o[0] > b[0] && o[0] < b[1] && o[2] < b[3] && o[3] > b[2]) b[4]]);
    function wo(u, v) = max([0, for (b = blocks) if (u >= b[0] && u <= b[1] && v >= b[2] && v <= b[3] && b[5] != "stone") b[4]]);
    difference() {
        union() {
            paint("brick") cube([len, h, T]);
            for (b = blocks) paint(b[5]) translate([b[0], b[2], T - 0.01]) difference() {
                cube([b[1] - b[0], b[3] - b[2], b[4] + 0.01]);
                if (b[6] == 1) for (v = [1.25 : 1.25 : b[3] - b[2] - 0.5]) translate([-1, v - 0.12, b[4] - 0.12]) cube([b[1] - b[0] + 2, 0.24, 1]);
            }
        }
        for (o = ops) translate([0, 0, -1]) linear_extrude(T + 8) opening_shape(o);
    }
    for (o = ops) opening_fill(o);
    for (o = ops) opening_trim(o, po(o));
    for (b = bands) paint("stone") {
        translate([0, b[0], T - 0.01]) cube([len, b[1] - b[0], b[2]]);
        for (k = blocks) if (k[5] != "stone" && b[0] >= k[2] - 0.01 && b[1] <= k[3] + 0.01)
            translate([k[0] - b[2] * 0.4, b[0], T + k[4] - 0.01]) cube([k[1] - k[0] + b[2] * 0.8, b[1] - b[0], b[2]]);
        if (b[3] == 1) for (u = [1.0 : (DET ? 3.2 : 2.4) : len - 0.6])
            translate([u, b[0] - 0.9, T - 0.01]) cube([0.6, 0.9, b[2] * 0.75 + wo(u, b[0] + 0.1)]);
    }
}

// ---- the facades --------------------------------------------------------------------------------
BANDS = [[19.5, 21, 0.8, 0], [46, ZS, 0.6, 0], [HC, HC + 3, 2.2, 1], [HT, HT + 2.5, 1.6, 1]];
BANDS_N = [[19.5, 21, 0.5, 0], [46, ZS, 0.6, 0], [HC, HC + 3, 2.2, 1], [HT, HT + 2.5, 1.6, 1]];
function abx(i) = PW + AB * (i + 0.5);
PAVS = [PW / 2, L - PW / 2];
S_OPS = concat(
    [for (i = [0 : NA - 1]) let(c = abs(i - (NA - 1) / 2) < 1.6) c ? [abx(i), 8, 0.3, 12.5, 1] : [abx(i), 9, 2.5, 12.5, 0]],
    [for (i = [0 : NA - 1]) [abx(i), 10, 14.5, 18.2, 0]],                        // transoms over the marquee
    [for (i = [0 : NA - 1]) [abx(i), AB - 7.5, 22.5, 37.5, 2]],                   // the big arched windows
    [for (i = [0 : NA - 1], s = [-1, 1], r = [[50, 55.8], [62.5, 67.5]]) [abx(i) + s * AB * 0.2, 3.4, r[0], r[1], 0]],
    [for (p = PAVS) [p, 7, 0.3, 12.5, 1]],
    [for (p = PAVS, s = [-1, 1]) [p + s * PW * 0.3, 3.6, 3, 12.5, 0]],
    [for (p = PAVS) [p, 8.5, 23, 43, 0]],
    [for (p = PAVS, s = [-1, 1], r = [[50, 55.8], [62.5, 67.5]]) [p + s * PW * 0.15, 3.4, r[0], r[1], 0]]);
S_BLOCKS = concat(
    [[-PJ, PW, 0, HT, PJ, "brick", 0], [L - PW, L + PJ, 0, HT, PJ, "brick", 0]],     // pavilions (u from -PJ)
    [for (x = [-PJ, PW - 2.5, L - PW, L + PJ - 2.5]) [x, x + 2.5, TL + 1, HC, PJ + 0.3, "brick", 1]],   // rusticated corners
    [[PW, L - PW, 0, TL, 0.4, "stone", 0], [-PJ, PW, 0, TL, PJ + 0.4, "stone", 0], [L - PW, L + PJ, 0, TL, PJ + 0.4, "stone", 0]],
    [for (k = [0 : NA]) [PW + AB * k - 1.6, PW + AB * k + 1.6, TL + 1, 46, 0.8, "stone", 0]]);   // pilasters
// the south wall is drawn from u = -PJ so the pavilion returns sit inside it
module w_south() translate([-PJ, 0, 0]) wall(L + 2 * PJ, HT, [for (o = S_OPS) [o[0] + PJ, o[1], o[2], o[3], o[4]]], BANDS,
    [for (b = S_BLOCKS) [b[0] + PJ, b[1] + PJ, b[2], b[3], b[4], b[5], b[6]]]);
NB  = C ? 13 : 9;            // north wall bays
NBW = L / NB;
N_OPS = concat(
    [for (i = [0 : NB - 1]) [NBW * (i + 0.5), i % 2 == 0 ? 6 : 4.5, i % 2 == 0 ? TL + 0.4 : TL + 3, TL + 9.5, i % 2 == 0 ? 1 : 0]],
    [for (i = [0 : NB - 1], r = [[50, 55.8], [62.5, 67.5]]) [NBW * (i + 0.5), 3.6, r[0], r[1], 0]]);   // below the deck: retaining fill, no windows
module w_north() wall(L, HT, N_OPS, BANDS_N, [[0, L, 0, TL, 0.3, "stone", 0]]);
EC = [D * 0.2, D * 0.5, D * 0.8];
E_OPS = concat([for (u = EC, r = [[23, 32], [35, 43], [50, 55.8], [62.5, 67.5]]) [u, 4.2, r[0], r[1], 0]]);
module w_end() wall(D, HT, E_OPS, BANDS, [[0, D, 0, TL, 0.4, "stone", 0], [D - 2.5, D, TL + 1, HC, 0.3, "brick", 1]]);

// annexes: two storeys up to the deck, front set back AY, back flush with the main north wall
AD = D - AY;
A_OPS = concat([for (i = [0 : 2]) [AL * (i + 0.5) / 3, i == 1 ? 8 : 5, i == 1 ? 0.3 : 2.5, i == 1 ? 10.5 : 9, i == 1 ? 1 : 0]],
               [for (i = [0 : 2]) [AL * (i + 0.5) / 3, 5, 12.5, 17.5, 0]]);
AE_OPS = [for (u = [AD * 0.25, AD * 0.5, AD * 0.75]) [u, 5, 12.5, 17.5, 0]];
A_BANDS = [[9.8, 10.6, 0.5, 0], [HA - 1.2, HA + 0.8, 1.0, 0]];
module w_annex_front() wall(AL, HA + 0.8, A_OPS, A_BANDS, [[0, AL, 0, 10.6, 0.4, "stone", 0]]);
module w_annex_end() wall(AD, HA + 0.8, concat(AE_OPS, [[AD * 0.5, 10, 0.3, 10.5, 1]]), A_BANDS, [[0, AD, 0, 10.6, 0.4, "stone", 0]]);
module w_annex_back() wall(AL, HA + 0.8, [], A_BANDS, []);

module wall_at(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([0, T, 0]) rotate([90, 0, 0]) children();

// ---- roof, chimney, marquee, canopies, sign -------------------------------------------------------
ZE = HT + 2.5;               // roof eave (top of the top cornice)
module hip(x0, y0, x1, y1, z, rise) hull() {
    translate([x0, y0, z]) cube([x1 - x0, y1 - y0, 0.01]);
    r = (y1 - y0) / 2;
    translate([x0 + r, (y0 + y1) / 2 - 0.05, z + rise - 0.01]) cube([max(0.1, x1 - x0 - 2 * r), 0.1, 0.01]);
}
module roof() paint("roof") difference() {
    hip(-PJ - 0.5, -0.5, L + PJ + 0.5, D + 0.5, ZE, RR + 0.2);
    hip(T, T, L - T, D - T, ZE - 0.01, RR - SK * 1.6);
}
CHX = C ? 14 : 11;  CHY = D - 12;  CHS = C ? 10 : 8;     // chimney (ESTIMATE)
module chimney() paint("brick") difference() {
    translate([CHX - CHS / 2, CHY - CHS / 2, ZE]) cube([CHS, CHS, RR + 14]);
    translate([CHX - CHS / 2 + 1.2, CHY - CHS / 2 + 1.2, ZE + RR + 10]) cube([CHS - 2.4, CHS - 2.4, 10]);
}
module chimney_cap() paint("stone") translate([CHX - CHS / 2 - 0.4, CHY - CHS / 2 - 0.4, ZE + RR + 12.6]) difference() {
    cube([CHS + 0.8, CHS + 0.8, 1.4]); translate([1.6, 1.6, -1]) cube([CHS - 2.4, CHS - 2.4, 4]);
}
MQD = 9;  MQZ = 13;          // marquee depth and underside
module marquee(rods = true) {
    paint("marquee") translate([PW + 0.5, -MQD, MQZ]) difference() {
        cube([L - 2 * PW - 1, MQD, 1.6]);
        translate([0.4, 0.4, 0.5]) cube([L - 2 * PW - 1.8, MQD - 0.4 - 0.01, 2]);
    }
    if (rods) paint("post") for (i = [0 : NA]) let(x = PW + AB * i + (i == 0 ? 1.5 : i == NA ? -1.5 : 0))
        hull() { translate([x - 0.12, -MQD + 0.6, MQZ + 1.4]) cube([0.24, 0.24, 0.24]); translate([x - 0.12, -0.3, MQZ + 9]) cube([0.24, 0.3, 0.24]); }
}
CZ = TL + 11;                // canopy eave at the posts
module canopy_strip(x0, x1, y0, y1, posts = true) {     // shed roof falling from the wall (y0) to the posts (y1)
    paint("canopy") hull() {
        translate([x0, y0, CZ + 2.2]) cube([x1 - x0, 0.01, 0.5]);
        translate([x0, y1 + 1.5, CZ]) cube([x1 - x0, 0.01, 0.5]);
    }
    paint("canopy") translate([x0, y1 + 1.5, CZ - 1.0]) cube([x1 - x0, 0.3, 1.5]);      // fascia
    if (posts) for (x = [x0 + 6 : 16 : x1 - 2]) translate([x, y1 - 0.5, TL]) post_y();
}
module post_y() paint("post") {     // canopy post with its Y brackets, foot at z = 0 (the deck)
        translate([-0.3, -0.3, 0]) cube([0.6, 0.6, CZ - TL - 1.6]);
        for (s = [-1, 1]) hull() { translate([-0.15, -0.15, CZ - TL - 4.5]) cube([0.3, 0.3, 0.3]); translate([s * 3 - 0.15, -0.15, CZ - TL - 0.9]) cube([0.3, 0.3, 0.3]); }
        hull() { translate([-0.15, -0.15, CZ - TL - 4.5]) cube([0.3, 0.3, 0.3]); translate([-0.15, -2.5, CZ - TL + 0.4]) cube([0.3, 0.3, 0.3]); }
}
module canopy_main(posts = true) canopy_strip(-0.01, L + 0.01, D, D + PD - 2.5, posts);
module canopy_annex(east, posts = true) let(x0 = east ? L : -AL, x1 = east ? L + AL : 0) canopy_strip(x0, x1, D, D + PD - 2.5, posts);
module annex_open_canopy(east) {     // the open shelter over the annex deck (west annex in the postcard)
    x0 = east ? L : -AL;  x1 = east ? L + AL : 0;
    paint("canopy") translate([x0, AY + 1, CZ + 0.3]) cube([x1 - x0, D - AY - 1, 0.5]);
    paint("canopy") translate([x0, AY + 0.7, CZ - 1.0]) cube([x1 - x0, 0.3, 1.5]);
    paint("post") for (x = [x0 + 4 : 10 : x1 - 2]) translate([x - 0.3, AY + 1.0, TL + 0.8]) cube([0.6, 0.6, CZ - TL - 0.5]);
    paint("post") for (z = [TL + 1.5, TL + 3.6]) translate([x0, AY + 0.6, z]) cube([x1 - x0, 0.25, 0.25]);   // railing
    paint("post") for (x = [x0 + 0.5 : 4 : x1]) translate([x, AY + 0.6, TL + 0.8]) cube([0.25, 0.25, 3.0]);
}
module annex_deck(east) let(x0 = east ? L : -AL) paint("deck") translate([x0, AY, HA]) cube([AL, AD, 0.8]);
module platform() paint("deck") translate([-AL, D, TL - 1.2]) cube([L + 2 * AL, PD, 1.2]);
module fill() paint("base") translate([-AL, D + 0.01, 0]) cube([L + 2 * AL, PD + 14, TL - 1.2]);   // embankment / retaining wall under the tracks (kit: foam or wood block)
// sign on the east annex (1930s RRPictureArchives photo); board faces east, stands on the deck
SGW = C ? 40 : 34;  SGH = 12;
module sign_board() {
    paint("sign") cube([SGW, SGH, 0.5]);
    paint("letters") translate([0, 0, 0.49]) linear_extrude(0.25) {
        translate([SGW / 2, SGH - 3.6]) text("UNION STATION", size = 2.9, font = "Liberation Sans:style=Bold", halign = "center");
        translate([SGW / 2, SGH - 6.4]) text("THE MILWAUKEE ROAD", size = 1.75, font = "Liberation Sans:style=Bold", halign = "center");
        translate([SGW / 2, SGH - 8.8]) text("UNION PACIFIC", size = 1.75, font = "Liberation Sans:style=Bold", halign = "center");
        translate([SGW / 2, SGH - 11.2]) text("S. I. RY.", size = 1.75, font = "Liberation Sans:style=Bold", halign = "center");
    }
}
module sign() translate([L + AL + 0.5, AY + (AD - SGW) / 2, TL + 0.8]) rotate([90, 0, 90]) sign_board();
// island platform umbrella shed: T posts in one row, flat butterfly roof 20 ft wide (module ISL ft)
ISL = 60;
module island_shed() {
    paint("canopy") for (s = [-1, 1]) hull() {
        translate([0, -0.01 + (s > 0 ? 0 : -0.01), 11.6]) cube([ISL, 0.02, 0.5]);
        translate([0, s * 10, 12.4]) cube([ISL, 0.01, 0.5]);
    }
    paint("post") for (x = [ISL / 6 : ISL / 3 : ISL]) translate([x, 0, 0]) {
        translate([-0.3, -0.3, 0]) cube([0.6, 0.6, 11.7]);
        for (s = [-1, 1]) hull() { translate([-0.15, -0.15, 8.5]) cube([0.3, 0.3, 0.3]); translate([-0.15, s * 6 - 0.15, 12.0]) cube([0.3, 0.3, 0.3]); }
    }
}

// ---- interior (waiting room on the track-level floor) ---------------------------------------------
WX0 = PW;  WX1 = L - PW;               // waiting room over the arched bays
WY0 = T + 0.8;  WY1 = WRD;
SWX = (WX0 + WX1) / 2;                 // stair well (ESTIMATE): centred, against the north wall
SWW = 12;  SWL = C ? 30 : 26;
NBENCH = C ? 8 : 4;
module floor2() {                      // the track-level floor, whole building inside the walls
    paint("floor") difference() {
        translate([T, T, TL - 1]) cube([L - 2 * T, D - 2 * T, 1]);
        translate([SWX - SWL / 2, WY1 - SWW - 1.5, TL - 2]) cube([SWL, SWW, 3]);
    }
    paint("floorband") difference() {             // dark border round the waiting-room floor
        translate([WX0 + 0.5, WY0, TL]) cube([WX1 - WX0 - 1, WY1 - WY0, 0.05]);
        translate([WX0 + 2.5, WY0 + 2, TL - 1]) cube([WX1 - WX0 - 5, WY1 - WY0 - 4, 2]);
    }
    paint("oak") translate([SWX - SWL / 2 - 0.6, WY1 - SWW - 2.1, TL]) difference() {    // balustrade round the well
        cube([SWL + 1.2, SWW + 0.6, 3.2]);
        translate([0.6, 0.6, -1]) cube([SWL, SWW + 1, 5]);
        if (DET) for (x = [1.4 : 1.2 : SWL]) translate([x, -1, 0.6]) cube([0.7, 3, 2.0]);
        if (DET) for (y = [1.4 : 1.2 : SWW - 0.6]) for (x = [-1, SWL]) translate([x, y, 0.6]) cube([3, 0.7, 2.0]);
    }
}
module wr_wall() {                     // waiting-room north wall: pilasters, arched openings to the concourse
    n = NA;  len = WX1 - WX0;
    difference() {
        union() {
            paint("plaster") cube([len, WRC - TL, 0.8]);
            paint("wainscot") translate([0, 0, 0.79]) cube([len, 4.5, 0.15]);
            paint("plaster") for (k = [0 : n]) translate([k * AB - 1.2 + (k == 0 ? 1.2 : k == n ? -1.2 : 0), 0, 0.79]) cube([2.4, WRC - TL - 3, 0.6]);
        }
        for (i = [0 : n - 1]) if (i % 2 == 0 && abs(AB * (i + 0.5) - len / 2) > SWL / 2 + 2)
            translate([AB * (i + 0.5), 0, -1]) linear_extrude(3) { translate([-4, -1]) square([8, 13]); translate([0, 12]) circle(r = 4, $fn = 32); }
    }
    paint("brass") for (k = [1 : n - 1]) translate([k * AB, 13, 1.4]) sphere(r = 0.9, $fn = 12);    // wall lamps
}
module wr_end() {                      // end wall: arched relief panel and a door
    len = WRD - WY0;
    paint("plaster") difference() { cube([len, WRC - TL, 0.8]); translate([len / 2 - 3, -1, -1]) cube([6, 10.5, 3]); }
    paint("wainscot") translate([0, 0, 0.79]) difference() { cube([len, 4.5, 0.15]); translate([len / 2 - 3, -1, -1]) cube([6, 10.5, 3]); }
    paint("plaster") translate([len / 2, 0, 0.79]) linear_extrude(0.35) difference() {
        union() { translate([-9, 11]) square([18, 6]); translate([0, 17]) circle(r = 9, $fn = 48); }
        union() { translate([-8, 12]) square([16, 5]); translate([0, 17]) circle(r = 8, $fn = 48); }
    }
    paint("doors") translate([len / 2 - 3, 0, 0.2]) cube([6, 9.5, 0.3]);
}
module wr_ceiling() {                  // flat ceiling on deep cross beams, chandeliers hang from it
    len = WX1 - WX0;  dep = WY1 - WY0;
    paint("plaster") translate([0, 0, 2.6]) cube([len, dep, 0.6]);
    paint("plaster") for (k = [0 : NA]) translate([min(max(k * AB - 0.9, 0), len - 1.8), 0, 0]) cube([1.8, dep, 2.61]);
    paint("plaster") for (y = [dep / 3, 2 * dep / 3]) translate([0, y - 0.6, 1.2]) cube([len, 1.2, 1.41]);
    paint("brass") for (i = [0 : NA - 1], y = [dep / 3, 2 * dep / 3]) if (i % 2 == 1 || NA < 5) translate([AB * (i + 0.5), y, 0]) {
        translate([-0.08, -0.08, -5.5]) cube([0.16, 0.16, 5.5]);
        translate([0, 0, -7.2]) cylinder(r1 = 0.6, r2 = 1.8, h = 1.7, $fn = 16);
        for (a = [0 : 60 : 300]) rotate(a) translate([1.9, 0, -6.2]) sphere(r = 0.35, $fn = 8);
    }
}
module stair() {                       // two flights and a landing from the lobby (z 0) to the floor (TL)
    run = SWL - 1;  w = SWW / 2 - 0.3;  n = 16;  rise = TL / 2;
    paint("oak") for (f = [0, 1]) for (i = [0 : n - 1]) {
        x = f == 0 ? i * (run - 6) / n : run - 6 - (i + 1) * (run - 6) / n;
        translate([x, f * (w + 0.6), 0]) cube([(run - 6) / n + 0.01, w, f * rise + (i + 1) * rise / n]);
    }
    paint("oak") translate([run - 6, 0, 0]) cube([6, 2 * w + 0.6, rise]);           // landing
    paint("wainscot") translate([0, w, 0]) cube([run - 6, 0.6, TL]);                  // centre wall
}
module bench() paint("oak") {          // double bench 14 ft
    translate([0, -1.6, 0]) cube([14, 3.2, 1.5]);
    translate([0, -0.25, 1.5]) cube([14, 0.5, 2.0]);
    for (x = [0, 6.8, 13.6]) translate([x, -1.8, 0]) cube([0.4, 3.6, 2.6]);
}
module counter() paint("oak") {        // ticket counter in the street lobby (ESTIMATE)
    cube([C ? 36 : 26, 3, 3.8]);
    translate([0, 2.4, 3.8]) cube([C ? 36 : 26, 0.6, 4]);
}
module interior() {
    floor2();
    wall_at(WX1, WY1, 180) translate([0, 0, 0]) translate([0, TL, 0]) wr_wall();    // u from east, faces south
    wall_at(WX0, WY0, 90) translate([0, TL, 0]) wr_end();
    wall_at(WX1, WY1, 270) translate([0, TL, 0]) wr_end();
    if (CUT == 0) translate([WX0, WY0, WRC - 3.2]) wr_ceiling();
    translate([SWX - SWL / 2 + 0.5, WY1 - SWW - 1.3, 0]) stair();
    for (i = [0 : NBENCH - 1]) let(r = i % 2, c = floor(i / 2), nc = ceil(NBENCH / 2))
        translate([WX0 + (WX1 - WX0) * (c + 0.5) / nc - 7, WY0 + 9 + r * (C ? 14 : 12), TL]) bench();
    translate([SWX - (C ? 18 : 13), 14, 0]) counter();
}

// ---- assembled ---------------------------------------------------------------------------------------
module base() paint("base") translate([-AL - 4, -16, -0.8]) cube([L + 2 * AL + 8, D + 16 + 2, 0.8]);
module walk() paint("walk") translate([-AL - 4, -14, 0]) cube([L + 2 * AL + 8, 14, 0.4]);
module annex(east) {
    x0 = east ? L : -AL;
    wall_at(x0, AY, 0) w_annex_front();
    wall_at(east ? L + AL : -AL, east ? AY : D, east ? 90 : 270) w_annex_end();
    wall_at(x0 + AL, D, 180) w_annex_back();
    annex_deck(east);
    canopy_annex(east);
    if (!east) annex_open_canopy(false);
}
module building_walls() {
    wall_at(0, 0, 0) w_south();
    wall_at(L, D, 180) w_north();
    wall_at(L, 0, 90) w_end();
    wall_at(0, D, 270) w_end();
}
module upper() { roof(); chimney(); chimney_cap(); }
module assembled() {
    base(); walk();
    if (CUT == 0) building_walls();
    else intersection() { building_walls(); translate([-50, -50, -5]) cube([L + 100, D + 100, ZS + 5]); }
    if (CUT == 0) upper();
    if (CUT == 0) paint("floor") translate([T, T, ZS - 1]) cube([L - 2 * T, D - 2 * T, 1]);   // 4th floor (hides the attic)
    marquee();
    annex(false); annex(true); sign();
    platform(); fill(); canopy_main();
    if (INTERIOR) interior();
}

// ---- kit layout -------------------------------------------------------------------------------------
BEDFT = BED * SCALE / 304.8 * 0.98;
GAPK = 10 * SCALE / 304.8;
function near(t, c) = len(c) == 0 ? t : [for (v = c) if (abs(v - t) == min([for (w = c) abs(w - t)])) v][0];
function edges(n, s0, sz, c) = let(u = [for (i = [0 : n]) i == 0 ? s0 : i == n ? s0 + sz : near(s0 + i * sz / n, c)],
                                   ok = min([for (i = [0 : n - 1]) u[i + 1] - u[i]]) > 0.5 &&
                                        max([for (i = [0 : n - 1]) u[i + 1] - u[i]]) <= BEDFT)
                               ok ? u : [for (i = [0 : n]) s0 + i * sz / n];
module split(sx, sy, x0 = 0, y0 = 0, xc = [], yc = []) {
    nx = ceil(sx / BEDFT);  ny = ceil(sy / BEDFT);
    ex = edges(nx, x0, sx, xc);  ey = edges(ny, y0, sy, yc);
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = 1 + i + j * nx;
        if (SECTION == 0 || SECTION == k) translate([i * GAPK, j * GAPK, 0]) intersection() {
            children();
            translate([ex[i], ey[j], -50]) cube([ex[i + 1] - ex[i], ey[j + 1] - ey[j], 300]);
        }
    }
}
SXC = [for (k = [0 : NA]) PW + PJ + AB * k];            // cuts on the pilaster centres (south wall)
NXC = [for (k = [1 : NB - 1]) NBW * k];
module lo(w, h0 = 0) translate([0, -h0, 0]) intersection() { children(); translate([-50, h0 - 1, -50]) cube([w + 100, ZS - h0 + 1, 200]); }
module up(w) translate([0, -ZS, 0]) intersection() { children(); translate([-50, ZS, -50]) cube([w + 100, 40, 200]); }
module kit() {
    if (PART == "south_lo") split(L + 2 * PJ + 4, ZS + 2, -2, -1.5, SXC, [TL + 0.75]) lo(L + 2 * PJ, -1.5) w_south();
    if (PART == "south_up") split(L + 2 * PJ + 4, HT + 3 - ZS, -2, 0, SXC) up(L + 2 * PJ) w_south();
    if (PART == "north_lo") split(L + 2, ZS + 2, -1, -1.5, NXC, [TL + 0.75]) lo(L, -1.5) w_north();
    if (PART == "north_up") split(L + 2, HT + 3 - ZS, -1, 0, NXC) up(L) w_north();
    if (PART == "end_lo")   split(D + 2, ZS + 2, -1, -1.5, [], [TL + 0.75]) lo(D, -1.5) w_end();
    if (PART == "end_up")   split(D + 2, HT + 3 - ZS, -1, 0) up(D) w_end();
    if (PART == "roof")     split(L + 2 * PJ + 2, D + 2, -PJ - 1, -1, [for (k = [0 : NA]) PW + AB * k]) translate([0, 0, -ZE]) roof();
    if (PART == "chimney" && SECTION <= 1) translate([0, 0, -ZE]) { chimney(); chimney_cap(); }
    if (PART == "marquee")  split(L - 2 * PW + 2, MQD + 1, PW - 0.5, -0.5) translate([0, 0, MQZ + 1.6]) rotate([180, 0, 0]) marquee(false);
    if (PART == "annex_front") split(AL + 1, HA + 3, -0.5, -0.5) w_annex_front();
    if (PART == "annex_end") split(AD + 1, HA + 3, -0.5, -0.5) w_annex_end();
    if (PART == "annex_back") split(AL + 1, HA + 3, -0.5, -0.5) w_annex_back();
    if (PART == "annex_deck") split(AL + 1, AD + 1, -AL - 0.5, AY - 0.5) translate([0, 0, -HA]) annex_deck(false);
    if (PART == "canopy_annex") split(AL + 1, PD + 1, -AL - 0.5, D - 0.5) translate([0, 0, CZ + 2.7]) rotate([180, 0, 0]) mirror([0, 1, 0]) canopy_annex(false, false);
    if (PART == "canopy_main") split(L + 1, PD + 1, -0.5, D - 0.5, [for (k = [1 : 20]) 16 * k - 2]) translate([0, 0, CZ + 2.7]) rotate([180, 0, 0]) mirror([0, 1, 0]) canopy_main(false);
    if (PART == "canopy_post" && SECTION <= 1) post_y();   // prints standing on its foot
    if (PART == "platform") split(L + 2 * AL + 1, PD + 1, -AL - 0.5, D - 0.5, [0, L]) translate([0, 0, -TL + 1.2]) platform();
    if (PART == "sign" && SECTION <= 1) sign_board();
    if (PART == "island_shed") split(ISL + 1, 22, -0.5, -11) translate([0, 0, 12.9]) rotate([180, 0, 0]) island_shed();
    if (PART == "base") split(L + 2 * AL + 10, D + 20, -AL - 5, -17, [0, L]) translate([0, 0, 0.8]) { base(); walk(); }
    if (PART == "floor2") split(L, D, 0, 0, SXC) translate([0, 0, -TL + 1]) floor2();
    if (PART == "wr_wall") split(WX1 - WX0 + 1, WRC - TL + 1, -0.5, -0.5, [for (k = [1 : NA - 1]) AB * k]) wr_wall();
    if (PART == "wr_end") split(WRD - WY0 + 1, WRC - TL + 1, -0.5, -0.5) wr_end();
    if (PART == "wr_ceiling") split(WX1 - WX0 + 1, WY1 - WY0 + 1, -0.5, -0.5, [for (k = [1 : NA - 1]) AB * k]) translate([0, 0, 3.2]) rotate([180, 0, 0]) mirror([0, 1, 0]) wr_ceiling();
    if (PART == "stair" && SECTION <= 1) stair();
    if (PART == "bench" && SECTION <= 1) translate([0, 1.8, 0]) bench();
    if (PART == "counter" && SECTION <= 1) counter();
}
FLATD = 10;
module flat() split(L + 2 * AL + 10, HT + 26, -AL - 5, -1, [0, L], [ZS]) translate([0, 0, FLATD + 0.6]) rotate([-90, 0, 0]) {
    intersection() { assembled(); translate([-AL - 50, -MQD - 2, -1]) cube([L + 2 * AL + 100, FLATD + MQD + 2, 200]); }
    paint("flat") translate([-AL - 2.5, FLATD, -0.8]) cube([L + 2 * AL + 5, 0.6, HT + 23]);
}
FT() if (PART == "all") assembled(); else if (PART == "flat") flat(); else kit();
