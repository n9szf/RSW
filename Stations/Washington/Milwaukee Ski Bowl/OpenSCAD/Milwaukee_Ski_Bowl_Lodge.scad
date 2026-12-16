// =====================================================================
//  MILWAUKEE ROAD - SNOQUALMIE (MILWAUKEE) SKI BOWL LODGE AND COVERED PLATFORM, HYAK, WASH.
//  Built by the railroad in the fall of 1937, opened 8 Jan 1938, doubled 1939,
//  burned 2 Dec 1949 and never rebuilt. Just east of the Snoqualmie Tunnel east portal,
//  across the main line from Hyak Substation No. 25.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE KIT MODEL - stand-alone, no libraries.
//
//  KNOWN
//   - HistoryLink 10314: the 1938 "two-story, 24-by-94-foot ski cabin"; skiers walked from
//     the train "through a covered tunnel" into it. 1939: a new wing doubled the lodge,
//     the old lounge became a dining room, a new larger lounge and a verandah were added.
//   - HistoryLink 10060: first floor waxing room and ski racks, second floor recreation
//     room with fireplace and a 94-foot lunch counter; covered concourse from the train
//     about 100 ft long in 1938, extended to 400 ft for 1939. Burned 2 Dec 1949; only the
//     fireplace stood. Wikipedia: about 200 ft long after 1939, held about 1,000 people.
//   - MPL Milwaukee Road Archives photos (reference only, in copyright), ids 8616-8635:
//     8616/8619/8621/8634 building it (1937): steep (about 12/12) gable roof with the ridge
//     along the track, wide horizontal lap siding, tall exterior chimney on the east gable
//     end, a brick chimney on the ridge near the west end, a cross gable on the slope side
//     with an upper-floor door reached by an outside stair; a long low platform shed along
//     the track with an open track side (posts with knee braces), a closed back wall and an
//     enclosed section next to the lodge (vertical boards, windows).
//     8626/8631/8635 (Jan-Feb 1938): stair parallel to the wall up to the gable door,
//     "SNOQUALMIE SKI LODGE" board under the cross gable, vertical boards in the gables,
//     shutters on lower windows, natural or light stain.
//     8625/8628/8623/8632 (1939): the lodge doubled to the WEST with a matching second block,
//     one long ridge, two front cross gables with stairs that run outward, a second-floor
//     verandah between them with X railings on posts, dark body with white trim and sash.
//     8617 (1939): the 400 ft platform shed, light paint, low gable roof, closed end walls.
//
//  INTERIOR = true (2026-12-16 backfill): waxing room and ski racks below, lunch counter, dining
//   tables, lounge and fireplaces above - all ESTIMATE; DEPOT_ROOF = false to look in.
//
//  ESTIMATE (flag - check against photos)
//   - Wall height 19 ft to the eave, second floor 10 ft above grade, roof 12/12 (ridge 31 ft),
//     cross gables 18 ft wide with the ridge at 28 ft, gable places 35-53 ft from each
//     block's west end. Every window and door place and size.
//   - The 1939 block taken as the same 94 ft as the first, joined with a 6 ft link: 194 ft
//     overall (sources: "doubled", "about 200 ft").
//   - Verandah 81 x 8 ft, posts about 9 ft apart. Stairs 4.5 ft wide.
//   - Track 42 ft north of the lodge's track wall; platform shed 14 ft deep, eaves 9 ft,
//     ridge 11.5 ft; 1938 shed 100 ft (x 20-120), 1939 shed 400 ft (x -180 to 220);
//     enclosed section and covered passage to the lodge (16 ft wide) at x 100-120.
//   - All colours. 1938: light natural stain, dark trim. 1939-49: dark brown, white trim.
//
//  Units: drawn in FEET, scaled by 304.8 / SCALE to mm.
//  x along the track, x = 0 is the WEST end of the 1939 lodge (tunnel to the west);
//  y = 0 is the slope (south, ski-bowl) face of the lodge, the track is +y (north).
//
//  SCALE: 29 = G (1:29), 48 = O (1:48), 87 = HO (1:87)
//  ERA  : 1 = Jan 1938 - 1939 (one block, 100 ft shed), 2 = 1939-1949 (doubled, 400 ft shed)
//  PART : "all"        everything in place, coloured (renders, checking) - not for printing
//         "walls"      lodge walls to the eave with openings and sash (print upright)
//         "roof"       lodge roof with gable ends and cross gables (print upright, no supports)
//         "verandah"   ERA 2 deck with X railing (print deck down)
//         "stairs"     outside stairs with landings (print on their side)
//         "details"    chimneys, verandah posts, name board, shutters, flag pole (print flat)
//         "passage"    covered passage from the platform shed to the lodge (print upright)
//         "shed_front" 50 ft shed module: posts, plate, knee braces (print flat; 2 or 8)
//         "shed_back"  50 ft shed module: closed back wall (print flat; 2 or 8)
//         "shed_roof"  50 ft shed module roof (print flat side down; 2 or 8)
//         "shed_end"   shed end wall (print flat; make 2)
//         "shed_room"  enclosed section next to the passage (print upright)
//         "platform"   50 ft plank platform module (print flat; 2 or 8 plus the room)
//  TILE : [i, j] cuts the chosen part into BED-mm square pieces; [-1,-1] = whole part.
//  PAINT: "" draws everything; a paint name draws only that colour (Blender script).
// =====================================================================
SCALE = 29;
ERA   = 2;
PART  = "all";
PAINT = "";
TILE  = [-1, -1];
BED   = 240;

S = 304.8 / SCALE;
$fn = 16;

// ---- colours (ESTIMATES) -------------------------------------------------------------
COL_BODY  = ERA == 1 ? "#B39A76" : "#4E3B30";
COL_TRIM  = ERA == 1 ? "#5A4636" : "#ECE9E0";
COL_ROOF  = "#4A4A47";  COL_GLASS = "#3F5866";  COL_DOOR = ERA == 1 ? "#6A4E38" : "#5B3F2C";
COL_BRICK = "#8E4A36";  COL_FOUND = "#A8A398";  COL_PLAT = "#857B6C";
COL_SHED  = "#CFC8B8";  COL_SHEDT = "#6B6258";  COL_SIGN = "#ECE8DC";  COL_LET = "#1E1E1E";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["chimney", COL_BRICK], ["foundation", COL_FOUND],
          ["platform", COL_PLAT], ["shed", COL_SHED], ["shedtrim", COL_SHEDT],
          ["sign", COL_SIGN], ["letters", COL_LET]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

// ---- main sizes (feet) ---------------------------------------------------------------
X0 = ERA == 1 ? 100 : 0;  X1 = 194;          // lodge ends (1938 block 100-194, 1939 block 0-94 + link)
D  = 24;  EAVE = 19;  F2 = 10;  T = 0.5;      // depth, eave, 2nd floor, wall thickness
PITCH = 1.0;  RIDGE = EAVE + PITCH * D / 2;  RT = 0.45;  OV = 1.5;  RAKE = 1.0;
GW = 18;  GRISE = PITCH * GW / 2;             // cross gable width, rise (ridge 28)
BLOCKS = ERA == 1 ? [100] : [0, 100];
GC = [for (b = BLOCKS) b + 44];               // cross gable centres
// stair direction from each landing: -1 runs down to the west, +1 to the east
SDIR = ERA == 1 ? [-1] : [-1, 1];
VER = [53, 134, 8];                           // verandah x0, x1, depth (ERA 2)

TRACK_Y = 66;                                 // main line centre
SY0 = 44;  SY1 = 58;  SEAVE = 9;  SRIDGE = 11.5;   // platform shed
SX = ERA == 1 ? [20, 120] : [-180, 220];
ROOM = [100, 120];                            // enclosed section of the shed
PAS  = [102, 118];                            // covered passage to the lodge
MOD  = 50;                                    // shed kit module length

// ---- openings: [pos, side, w, h, sill, kind] side 0 front(y=0) 1 back(y=D) 2 west 3 east
//      kind 0 window, 1 door
function blockwins(b) = concat(
    [for (x = [5, 11, 17, 23, 29, 59, 65, 71, 77, 83, 89]) [b + x, 0, 3, 4.5, 12.5, 0]],
    [for (x = [6, 14, 22, 30, 60, 68, 76, 84, 90]) [b + x, 0, 3.5, 4, 3.2, 0]],
    [[b + 44, 0, 4, 7.5, F2 + 0.3, 1], [b + 44, 0, 3.5, 7, 0.6, 1]],
    [for (x = [8, 14, 30, 36, 52, 58, 74, 80]) [b + x, 1, 3, 4.5, 12.5, 0]],
    [for (x = [8, 28, 48, 68, 86]) if (!(b + x > PAS[0] - 2 && b + x < PAS[1] + 2)) [b + x, 1, 3, 3, 4.2, 0]]);
OPEN = concat([for (b = BLOCKS) each blockwins(b)],
    [[(PAS[0] + PAS[1]) / 2, 1, 6, 7.5, 0.6, 1]],                 // passage door
    [for (y = [7, 17]) [y, 2, 3, 4.5, 12.5, 0]], [for (y = [7, 17]) [y, 2, 3, 4, 3.2, 0]],
    [for (y = [5, 19]) [y, 3, 3, 4.5, 12.5, 0]], [for (y = [5, 19]) [y, 3, 3, 4, 3.2, 0]],
    ERA == 2 ? [[97, 0, 3.5, 7, 0.6, 1], [97, 0, 3.5, 7.5, F2 + 0.3, 1]] : []);  // link doors

// placement of a 2D/3D thing on a wall face: local x along the wall, z up, local y outward
module onwall(side, p) {
    if (side == 0) translate([p, 0, 0]) rotate([0, 0, 0]) children();
    if (side == 1) translate([p, D, 0]) rotate([0, 0, 180]) children();
    if (side == 2) translate([X0, p, 0]) rotate([0, 0, -90]) children();
    if (side == 3) translate([X1, p, 0]) rotate([0, 0, 90]) children();
}
// local frame: wall surface at y=0, outside is -y

module shell(x0, x1, y0, y1, h, t) difference() {
    translate([x0, y0, 0]) cube([x1 - x0, y1 - y0, h]);
    translate([x0 + t, y0 + t, -1]) cube([x1 - x0 - 2 * t, y1 - y0 - 2 * t, h + 2]);
}

// ---- lodge walls --------------------------------------------------------------------
module lodge_walls(kit = false) {
    paint("walls") difference() {
        shell(X0, X1, 0, D, EAVE, T);
        for (z = [1.8 : 0.8 : EAVE - 0.5])           // lap siding shadow lines
            difference() {
                translate([X0 - 1, -1, z]) cube([X1 - X0 + 2, D + 2, 0.07]);
                translate([X0 + 0.06, 0.06, z - 1]) cube([X1 - X0 - 0.12, D - 0.12, 2]);
            }
        for (o = OPEN) onwall(o[1], o[0]) translate([-o[2] / 2, -1, o[4]]) cube([o[2], T + 2, o[3]]);
    }
    paint("foundation") difference() {
        translate([X0 - 0.1, -0.1, 0]) cube([X1 - X0 + 0.2, D + 0.2, 1.6]);
        translate([X0 + T, T, -1]) cube([X1 - X0 - 2 * T, D - 2 * T, 4]);
        for (o = OPEN) if (o[4] < 1.6) onwall(o[1], o[0]) translate([-o[2] / 2, -1, o[4]]) cube([o[2], T + 2, o[3]]);
    }
    paint("trim") {
        for (o = OPEN) onwall(o[1], o[0]) {                // casings, sash bars
            difference() {
                translate([-o[2] / 2 - 0.35, -0.12, o[4] - (o[5] ? 0 : 0.3)]) cube([o[2] + 0.7, 0.12, o[3] + 0.3 + (o[5] ? 0 : 0.3)]);
                translate([-o[2] / 2, -1, o[4]]) cube([o[2], 2, o[3]]);
            }
            if (o[5] == 0) {
                translate([-0.07, 0.1, o[4]]) cube([0.14, 0.15, o[3]]);
                translate([-o[2] / 2, 0.1, o[4] + o[3] * 0.5 - 0.07]) cube([o[2], 0.15, 0.14]);
            }
        }
        for (c = [[X0, 0], [X1, 0], [X0, D], [X1, D]])     // corner boards
            translate([c[0] - 0.12 - (c[0] == X1 ? -0.12 : 0) - 0.4 * (c[0] == X0 ? 1 : 0) + (c[0] == X1 ? -0.28 : 0),
                       c[1] - 0.12 - (c[1] == D ? -0.12 : 0) - 0.4 * (c[1] == 0 ? 1 : 0) + (c[1] == D ? -0.28 : 0), 1.6])
                cube([0.52, 0.52, EAVE - 1.6]);
        translate([X0 - 0.12, -0.12, EAVE - 0.8]) difference() {      // frieze board
            cube([X1 - X0 + 0.24, D + 0.24, 0.8]);
            translate([0.24, 0.24, -1]) cube([X1 - X0 - 0.24, D - 0.24, 3]);
        }
    }
    if (!kit) {
        paint("glass") for (o = OPEN) if (o[5] == 0) onwall(o[1], o[0]) translate([-o[2] / 2, 0.3, o[4]]) cube([o[2], 0.05, o[3]]);
        paint("doors") for (o = OPEN) if (o[5] == 1) onwall(o[1], o[0]) translate([-o[2] / 2, 0.3, o[4]]) cube([o[2], 0.1, o[3]]);
        paint("doors") translate([X0 + 0.1, 0.1, F2 - 0.3]) cube([X1 - X0 - 0.2, D - 0.2, 0.3]);   // floor
    }
}

// ---- lodge roof ---------------------------------------------------------------------
module gable2d(w, rise) polygon([[0, 0], [w, 0], [w / 2, rise]]);
module roofslabs(x0, x1, w, eave, pitch, ov, t) {     // gable roof along x over y 0..w, eaves at z=eave
    a = atan(pitch);
    for (s = [0, 1]) translate([x0, s == 0 ? 0 : w, eave]) mirror([0, s, 0])
        rotate([a, 0, 0]) translate([0, -ov / cos(a), 0]) cube([x1 - x0, (w / 2 + ov) / cos(a) + t * pitch, t]);
}
module lodge_roof() {
    paint("roof") difference() {
        union() {
            difference() {
                roofslabs(X0 - RAKE, X1 + RAKE, D, EAVE, PITCH, OV, RT);
                for (c = GC) translate([c - GW / 2 + 0.01, -OV - 2, EAVE - 3]) cube([GW - 0.02, OV + 2 - T, 3 + GRISE - 0.6]);
            }
            for (c = GC) translate([c + GW / 2, 0, 0]) rotate([0, 0, 90]) translate([-OV - 1, 0, 0])   // cross gables
                intersection() {
                    roofslabs(0, 10.5, GW, EAVE, PITCH, OV, RT);
                    translate([0, -5, 0]) cube([10.5 + OV, GW + 10, 40]);
                }
        }
        translate([X0 + T, T, EAVE - 3]) cube([X1 - X0 - 2 * T, D - 2 * T, 3.01]);   // keep the inside open
    }
    paint("walls") {                                      // gable ends and cross-gable fronts
        for (x = [X0, X1 - T]) translate([x, 0, EAVE]) rotate([90, 0, 90]) linear_extrude(T) gable2d(D, D / 2 * PITCH);
        for (c = GC) translate([c - GW / 2, T, EAVE]) rotate([90, 0, 0]) linear_extrude(T) gable2d(GW, GRISE);
    }
    paint("trim") {                                      // battens on gables, vents
        for (x = [X0 - 0.1, X1]) for (y = [1 : 1.2 : D - 1]) let(h = (y < D / 2 ? y : D - y) * PITCH - 0.3)
            if (h > 0.3) translate([x, y - 0.1, EAVE]) cube([0.1, 0.2, h]);
        for (c = GC) for (u = [0.9 : 1.2 : GW - 0.9]) let(h = (u < GW / 2 ? u : GW - u) * PITCH - 0.3)
            if (h > 0.3) translate([c - GW / 2 + u - 0.1, -0.1, EAVE]) cube([0.2, 0.1, h]);
        for (c = GC) translate([c - 1.2, -0.15, EAVE + 3.5]) cube([2.4, 0.15, 3.2]);   // louvre vent
        for (x = [X0 - 0.15, X1]) translate([x, D / 2 - 1.25, EAVE + 3]) cube([0.15, 2.5, 3.5]);   // attic windows
    }
    if (PART == "all") paint("glass") for (x = [X0 - 0.2, X1 + 0.05]) translate([x, D / 2 - 0.95, EAVE + 3.3]) cube([0.15, 1.9, 2.9]);
}

// ---- chimneys -------------------------------------------------------------------------
CH_END = [X1, D / 2, 5, 3, RIDGE + 3];                       // exterior chimney on the east end
CH_RIDGE = concat([[112, D / 2, 3, 3, RIDGE + 3.5]], ERA == 2 ? [[97, D / 2, 3, 3, RIDGE + 3.5], [8, D / 2, 3, 3, RIDGE + 3.5]] : []);
module chimneys(flat = false) paint("chimney") {
    translate([CH_END[0], CH_END[1] - CH_END[2] / 2, 0]) {
        cube([CH_END[3], CH_END[2], CH_END[4] - 4]);
        translate([0.4, 0.75, 0]) cube([CH_END[3] - 0.8, CH_END[2] - 1.5, CH_END[4]]);   // stepped top
    }
    for (c = CH_RIDGE) translate([c[0] - c[2] / 2, c[1] - c[3] / 2, RIDGE - 4]) cube([c[2], c[3], c[4] - RIDGE + 4]);
}

// ---- stairs (landing at the gable door, run parallel to the wall) --------------------
RISE = F2;  NST = 16;  TREAD = 0.9;  SW = 4.5;  LAND = 5.5;
module stair(c, dir) {
    paint("trim") translate([c - LAND / 2, -LAND, F2 - 0.5]) cube([LAND, LAND, 0.5]);   // landing
    paint("trim") for (i = [0 : NST - 1]) let(x = c + dir * (LAND / 2 + i * TREAD))
        translate([dir > 0 ? x : x - TREAD, -SW, F2 - (i + 1) * RISE / (NST + 1) - 0.12]) cube([TREAD + 0.1, SW, 0.18]);
    paint("trim") for (y = [-SW, -0.4]) hull() {                                         // stringers
        translate([c + dir * LAND / 2 - 0.2, y, F2 - 0.6]) cube([0.4, 0.4, 0.6]);
        translate([c + dir * (LAND / 2 + NST * TREAD) - 0.2, y, 0]) cube([0.4, 0.4, 0.6]);
    }
    paint("trim") for (y = [-SW]) hull() {                                               // hand rail
        translate([c + dir * LAND / 2 - 0.1, y, F2 + 3]) cube([0.2, 0.25, 0.25]);
        translate([c + dir * (LAND / 2 + NST * TREAD) - 0.1, y, 3]) cube([0.2, 0.25, 0.25]);
    }
    paint("trim") for (k = [0 : 4]) let(x = c + dir * (LAND / 2 + k * NST * TREAD / 4))
        translate([x - 0.15, -SW, 0]) cube([0.3, 0.3, F2 + 3 - k * RISE / 4 * (NST / (NST + 1))]);
    paint("trim") for (x = [c - LAND / 2, c + LAND / 2 - 0.4]) translate([x, -LAND, 0]) cube([0.4, 0.4, F2 + 3]);   // landing posts
    paint("trim") translate([c - LAND / 2, -LAND, F2 + 2.75]) cube([LAND, 0.25, 0.25]);
}

// ---- verandah (ERA 2) -------------------------------------------------------------------
module xrail(len, h) {
    n = max(1, round(len / 4));  p = len / n;
    cube([len, 0.25, 0.3]);  translate([0, 0, h - 0.3]) cube([len, 0.25, 0.3]);
    for (i = [0 : n - 1]) translate([i * p, 0, 0]) {
        translate([0, 0, 0]) cube([0.25, 0.25, h]);
        for (m = [0, 1]) translate([m * p, 0, 0]) mirror([m, 0, 0]) hull() {
            translate([0, 0, 0.3]) cube([0.2, 0.2, 0.2]);
            translate([p - 0.2, 0, h - 0.5]) cube([0.2, 0.2, 0.2]);
        }
    }
    translate([len - 0.25, 0, 0]) cube([0.25, 0.25, h]);
}
module verandah_deck() paint("trim") {
    translate([VER[0], -VER[2], F2 - 0.8]) cube([VER[1] - VER[0], VER[2], 0.8]);
    translate([VER[0], -VER[2], F2]) xrail(VER[1] - VER[0], 3.5);
    for (x = [VER[0], VER[1] - 0.25]) translate([x + (x == VER[0] ? 0.25 : 0), -VER[2], F2]) rotate([0, 0, 90]) xrail(VER[2] - 0.2, 3.5);
}
VPOSTS = [for (i = [0 : 9]) VER[0] + 0.5 + i * (VER[1] - VER[0] - 1) / 9];
module verandah_posts() paint("trim") for (x = VPOSTS) translate([x - 0.3, -VER[2] + 0.2, 0]) cube([0.6, 0.6, F2 - 0.8]);

// ---- name board, shutters, flag pole ---------------------------------------------------
module nameboard() {
    paint("sign") cube([13, 0.25, 1.5]);
    paint("letters") translate([6.5, -0.08, 0.75]) rotate([90, 0, 0]) linear_extrude(0.1)
        text("SNOQUALMIE SKI LODGE", size = 0.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module nameboards() { c = GC[len(GC) - 1]; translate([c - 6.5, -0.4, EAVE - 0.4]) nameboard(); }
module shutters() paint("doors") for (o = OPEN) if (o[1] == 0 && o[5] == 0 && o[4] < 5) onwall(0, o[0])
    for (s = [-1, 1]) translate([s * (o[2] / 2 + 0.45 + 0.75) - 0.75, -0.3, o[4]]) cube([1.5, 0.15, o[3]]);
module flagpole() { c = GC[len(GC) - 1]; paint("trim") translate([c, -0.6, EAVE + GRISE - 1]) cylinder(d = 0.35, h = 16); }

// ---- covered passage, shed room, platform shed -----------------------------------------
module passage() {
    w = PAS[1] - PAS[0];  h = 9;  r = 0.6;
    paint("shed") difference() {
        union() {
            translate([PAS[0], D, 0]) cube([w, SY0 - D, h]);
            translate([PAS[0], D, h]) rotate([90, 0, 90]) translate([SY0 - D, 0, 0]) mirror([1, 0, 0]) linear_extrude(0.01) square(0.01);
        }
        translate([PAS[0] + T, D - 1, -1]) cube([w - 2 * T, SY0 - D + 2, h + 0.5]);
        for (y = [D + 5, D + 13]) for (x = [PAS[0] - 1, PAS[1] - 1]) translate([x, y, 3.5]) cube([2, 3, 3.5]);
    }
    paint("shedtrim") for (y = [D + 5, D + 13]) for (x = [PAS[0] - 0.1, PAS[1]]) translate([x, y, 3.5]) difference() {
        translate([0, -0.3, -0.3]) cube([0.1, 3.6, 4.1]); translate([-1, 0, 0]) cube([2, 3, 3.5]); }
    paint("roof") translate([PAS[0], D, 0]) rotate([0, 0, 90]) translate([0, -w, 0])
        roofslabs(0, SY0 - D, w, h, r, 1, 0.35);
    paint("shed") for (y = [D, SY0 - T]) translate([PAS[0], y, h]) rotate([90, 0, 0]) translate([0, 0, -T]) linear_extrude(T) gable2d(w, w / 2 * r);
}
module shed_roof_solid(x0, x1) paint("roof") {
    a = atan((SRIDGE - SEAVE) / ((SY1 - SY0) / 2));
    hull() {
        translate([x0, SY0 - 1, SEAVE - 0.35]) cube([x1 - x0, SY1 - SY0 + 2.5, 0.35]);
        translate([x0, (SY0 + SY1) / 2 - 0.1, SRIDGE]) cube([x1 - x0, 0.2, 0.01]);
    }
}
module shed_back(x0, x1, door = false) {
    paint("shed") difference() {
        translate([x0, SY0, 0]) cube([x1 - x0, T, SEAVE]);
        for (z = [1 : 0.7 : SEAVE - 0.3]) translate([x0 - 1, SY0 + T - 0.05, z]) cube([x1 - x0 + 2, 1, 0.06]);
        if (door) translate([PAS[0] + T, SY0 - 1, 0.8]) cube([PAS[1] - PAS[0] - 2 * T, 3, 7.5]);
    }
    paint("shedtrim") translate([x0, SY0 + T, SEAVE - 0.6]) cube([x1 - x0, 0.3, 0.6]);
}
SPOSTS = function(x0, x1) [for (x = [x0 + 5 : 10 : x1 - 1]) x];
module shed_front(x0, x1) paint("shedtrim") {
    y = SY1 - 0.6;
    translate([x0, y, SEAVE - 0.9]) cube([x1 - x0, 0.6, 0.9]);                 // plate
    for (x = SPOSTS(x0, x1)) {
        translate([x - 0.3, y, 0.8]) cube([0.6, 0.6, SEAVE - 1.6]);
        for (m = [-1, 1]) hull() {                                            // knee braces
            translate([x + m * 0.3 - 0.15, y + 0.1, SEAVE - 3.2]) cube([0.3, 0.4, 0.3]);
            translate([x + m * 2.6 - 0.15, y + 0.1, SEAVE - 1.1]) cube([0.3, 0.4, 0.3]);
        }
    }
}
module shed_end(x) paint("shed") translate([x, SY0, 0]) rotate([90, 0, 90]) linear_extrude(T)
    polygon([[0, 0], [SY1 - SY0, 0], [SY1 - SY0, SEAVE], [(SY1 - SY0) / 2, SRIDGE - 0.3], [0, SEAVE]]);
module shed_room() {
    paint("shed") difference() {
        translate([ROOM[0], SY0, 0]) cube([ROOM[1] - ROOM[0], SY1 - SY0, SEAVE]);
        translate([ROOM[0] + T, SY0 + T, -1]) cube([ROOM[1] - ROOM[0] - 2 * T, SY1 - SY0 - 2 * T, SEAVE + 2]);
        for (x = [ROOM[0] + 4, ROOM[1] - 7]) translate([x, SY1 - 1, 3.5]) cube([3, 2, 3.5]);   // track-side windows
        translate([(ROOM[0] + ROOM[1]) / 2 - 3, SY1 - 1, 0.8]) cube([6, 2, 7.5]);              // big doorway
        translate([PAS[0] + T, SY0 - 1, 0.8]) cube([PAS[1] - PAS[0] - 2 * T, 3, 7.5]);         // to the passage
        for (x = [ROOM[0] + 1 : 0.8 : ROOM[1] - 1]) translate([x, SY1 - 0.08, 0.9]) cube([0.07, 1, SEAVE - 1.2]);  // vertical boards
    }
    paint("shedtrim") for (x = [ROOM[0] + 4, ROOM[1] - 7]) translate([x, SY1, 3.5]) difference() {
        translate([-0.3, 0, -0.3]) cube([3.6, 0.1, 4.1]); translate([0, -1, 0]) cube([3, 2, 3.5]); }
    if (PART == "all") paint("glass") for (x = [ROOM[0] + 4, ROOM[1] - 7]) translate([x, SY1 - 0.4, 3.5]) cube([3, 0.05, 3.5]);
}
module platform(x0, x1) paint("platform") difference() {
    translate([x0, SY0, 0]) cube([x1 - x0, SY1 + 2 - SY0, 0.8]);
    for (x = [x0 + 0.5 : 0.5 : x1 - 0.1]) translate([x, SY0 - 1, 0.74]) cube([0.04, SY1 - SY0 + 5, 1]);
}

// ---- whole scene --------------------------------------------------------------------
// ---- interior (nightly buildings 2026-12-16, Tom 13 Dec: every building gets an interior) ----------
// HistoryLink 10060 / 10314: 1st floor waxing room and ski racks; 2nd floor recreation room with a
// fireplace and a 94 ft lunch counter; 1939: the old lounge became the dining room and a new, larger
// lounge was built in the new wing. ESTIMATE: every place and size, the counter as 84 ft along the
// track wall, the link partitions, tables, benches and racks.  DEPOT_ROOF = false leaves off the
// lodge roof so the 2nd floor shows from above.
INTERIOR = true;
DEPOT_ROOF = true;
module table(x, y, l, w) paint("doors") { translate([x, y, F2 + 2.3]) cube([l, w, 0.2]);
    for (dx = [0.2, l - 0.5], dy = [0.2, w - 0.5]) translate([x + dx, y + dy, F2]) cube([0.3, 0.3, 2.3]); }
module interior() {
    paint("doors") translate([X0 + T, T, 1.5]) cube([X1 - X0 - 2 * T, D - 2 * T, 0.1]);      // 1st floor
    for (b = BLOCKS) {
        paint("doors") for (x = [b + 2 : 1.5 : b + 38]) {                                       // ski racks, town wall
            translate([x, T + 0.1, 1.6]) cube([0.15, 1.6, 6]); }
        paint("trim") translate([b + 2, T + 0.1, 6.5]) cube([36.3, 1.8, 0.2]);
        paint("doors") for (x = [b + 50 : 12 : b + 86]) translate([x, D / 2 - 1.5, 1.6]) cube([8, 3, 2.8]);   // waxing benches
        paint("doors") for (x = [b + 50 : 12 : b + 86]) translate([x, 2.5, 1.6]) cube([8, 1.5, 1.5]);         // seats
    }
    if (ERA == 2) paint("walls") for (x = [94, 100]) difference() {                            // link walls, both floors
        translate([x - 0.2, T, 1.6]) cube([0.4, D - 2 * T, EAVE - 2]);
        translate([x - 1, D / 2 - 2, 1.5]) cube([2, 4, 7.5]); translate([x - 1, D / 2 - 2, F2]) cube([2, 4, 7.5]); }
    // 2nd floor
    c0 = ERA == 2 ? 106 : X0 + 6;
    paint("doors") translate([c0, D - T - 3.2, F2]) cube([84, 2.2, 3.4]);                       // lunch counter
    paint("trim") for (x = [c0 + 1 : 2.5 : c0 + 83]) translate([x, D - T - 5, F2]) cylinder(d = 1.1, h = 2.4, $fn = 8);   // stools
    for (x = [c0 + 2 : 10 : X1 - 12]) table(x, 3.5, 6, 3);                                       // dining tables
    paint("chimney") translate([X1 - T - 2.5, D / 2 - 3, F2]) cube([2.5, 6, 5]);                  // fireplace (east end)
    if (ERA == 2) {                                                                             // 1939 lounge, west wing
        for (x = [10 : 12 : 82], y = [4, 15]) table(x, y, 5, 3);
        paint("doors") for (x = [12 : 20 : 72]) translate([x, D - T - 2, F2]) cube([12, 1.6, 1.6]);   // settees
        paint("chimney") translate([6, D / 2 - 3, F2]) cube([3, 6, 5]);                             // fireplace at the west ridge chimney
    }
}

module scene() {
    lodge_walls();
    if (INTERIOR) interior();
    if (DEPOT_ROOF) lodge_roof();
    chimneys();
    for (i = [0 : len(GC) - 1]) stair(GC[i], SDIR[i]);
    if (ERA == 2) { verandah_deck(); verandah_posts(); }
    nameboards(); shutters(); flagpole();
    passage();
    platform(SX[0] - 5, SX[1] + 5);
    shed_room();
    shed_back(SX[0], ROOM[0]); shed_back(ROOM[1], SX[1]);
    shed_front(SX[0], ROOM[0]); shed_front(ROOM[1], SX[1]);
    shed_roof_solid(SX[0], SX[1] + 0.01);
    shed_end(SX[0]); shed_end(SX[1] - T);
}

// ---- kit parts, laid out for printing (feet, before scaling) --------------------------
module kit() {
    if (PART == "walls")  translate([-X0, 0, 0]) lodge_walls(kit = true);
    if (PART == "roof") difference() { translate([-X0 + RAKE, OV + 1.5, -EAVE + 1.4]) lodge_roof(); translate([-50, -50, -10]) cube([400, 200, 10]); }
    if (PART == "verandah" && ERA == 2) translate([-VER[0], VER[2], -F2 + 0.8]) verandah_deck();
    if (PART == "stairs") for (i = [0 : len(GC) - 1])
        translate([i * (NST * TREAD + LAND + 3), 0, 5.0]) rotate([-90, 0, 0])
            translate([-GC[i] + (SDIR[i] > 0 ? LAND / 2 : NST * TREAD + LAND / 2) , SW + 0.5, 0]) stair(GC[i], SDIR[i]);
    if (PART == "details") {
        translate([0, 0, 0]) rotate([0, 90, 0]) translate([-CH_END[0] - CH_END[3], -CH_END[1] + CH_END[2] / 2, 0])
            mirror([0, 0, 0]) children(0);
    }
    if (PART == "passage")  translate([-PAS[0], -D + 1, 0]) passage();
    if (PART == "shed_front") rotate([-90, 0, 0]) translate([0, -SY1, 0]) shed_front(0, MOD);
    if (PART == "shed_back")  translate([0, SEAVE, 0]) rotate([90, 0, 0]) translate([0, -SY0, 0]) shed_back(0, MOD);
    if (PART == "shed_roof")  translate([0, -SY0 + 1, -SEAVE + 0.35]) shed_roof_solid(0, MOD);
    if (PART == "shed_end") for (i = [0, 1]) translate([i * 16 + 12, 0, 0]) rotate([0, -90, 0]) translate([0, -SY0, 0]) shed_end(0);
    if (PART == "shed_room")  translate([-ROOM[0], -SY0, 0]) shed_room();
    if (PART == "platform")   translate([0, -SY0, 0]) platform(0, MOD);
}
// details laid flat, side by side along x
module details_flat() {
    // east chimney lying on its back
    translate([0, 0, CH_END[3]]) rotate([0, 90, 0]) paint("chimney")
        { cube([CH_END[3], CH_END[2], CH_END[4] - 4]); translate([0.4, 0.75, 0]) cube([CH_END[3] - 0.8, CH_END[2] - 1.5, CH_END[4]]); }
    for (i = [0 : len(CH_RIDGE) - 1]) translate([0, 7 + i * 4, 0]) paint("chimney") cube([CH_RIDGE[i][4] - RIDGE + 4, 3, 3]);
    if (ERA == 2) for (i = [0 : len(VPOSTS) - 1]) translate([0, 20 + i * 1.2, 0]) paint("trim") cube([F2 - 0.8, 0.6, 0.6]);
    translate([12, 8, 0]) rotate([90, 0, 0]) translate([0, 0.25, 0]) nameboard();
    translate([12, 11, 0]) paint("trim") rotate([0, 90, 0]) translate([-0.175, 0, 0]) cylinder(d = 0.35, h = 16);
    nsh = len([for (o = OPEN) if (o[1] == 0 && o[5] == 0 && o[4] < 5) 1]);
    for (i = [0 : 2 * nsh - 1]) translate([30 + (i % 10) * 2, (floor(i / 10)) * 4.5, 0]) paint("doors") cube([1.5, 4, 0.15]);
}

function partbb() =
    PART == "walls"      ? [[-0.6, -0.6], [X1 - X0 + 0.6, D + 0.6]] :
    PART == "roof"       ? [[-0.1, 0], [X1 - X0 + 2 * RAKE + 0.1, D + 2 * OV + 3.2]] :
    PART == "verandah"   ? [[0, 0], [VER[1] - VER[0], VER[2] + 0.1]] :
    PART == "stairs"     ? [[-1, -2], [len(GC) * (NST * TREAD + LAND + 3), F2 + 4]] :
    PART == "details"    ? [[-1, -1], [max(CH_END[4], 52), 33]] :
    PART == "passage"    ? [[-1.5, 0], [PAS[1] - PAS[0] + 1.5, SY0 - D + 1.5]] :
    PART == "shed_front" ? [[-3, -1], [MOD + 3, SEAVE + 1]] :
    PART == "shed_back"  ? [[-1, -1], [MOD + 1, SEAVE + 1]] :
    PART == "shed_roof"  ? [[0, 0], [MOD, SY1 - SY0 + 2.5]] :
    PART == "shed_end"   ? [[-1, -1], [30, SY1 - SY0 + 1]] :
    PART == "shed_room"  ? [[-0.5, -0.5], [ROOM[1] - ROOM[0] + 0.5, SY1 - SY0 + 0.5]] :
    PART == "platform"   ? [[0, 0], [MOD, SY1 + 2 - SY0]] : [[0, 0], [1, 1]];

module part_ft() { if (PART == "details") details_flat(); else kit(); }
module scaled() scale(S) { if (PART == "all") scene(); else part_ft(); }

BB = partbb();
NX = ceil((BB[1][0] - BB[0][0]) * S / BED);  NY = ceil((BB[1][1] - BB[0][1]) * S / BED);
echo(str("PART ", PART, " SCALE 1:", SCALE, " ERA ", ERA, " tiles ", NX, " x ", NY));
if (TILE[0] < 0 || PART == "all") scaled();
else translate([-(BB[0][0] * S + TILE[0] * BED), -(BB[0][1] * S + TILE[1] * BED), 0]) intersection() {
    scaled();
    translate([BB[0][0] * S + TILE[0] * BED, BB[0][1] * S + TILE[1] * BED, -1]) cube([BED, BED, 2000]);
}
